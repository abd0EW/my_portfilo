import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:abdulrahman/core/theme.dart';

class ConstellationBackground extends StatefulWidget {
  const ConstellationBackground({super.key, required this.child});

  final Widget child;

  @override
  State<ConstellationBackground> createState() =>
      _ConstellationBackgroundState();
}

class _ConstellationBackgroundState extends State<ConstellationBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ticker = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
  )..repeat();

  final _field = _Field();

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  void _onPointer(PointerEvent e) => _field.pointer = e.localPosition;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onExit: (_) => _field.pointer = null,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerHover: _onPointer,
        onPointerMove: _onPointer,
        onPointerDown: _onPointer,
        child: ColoredBox(
          color: AppColors.bg,
          child: Stack(
            children: [
              Positioned.fill(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _ConstellationPainter(_ticker, _field),
                  ),
                ),
              ),
              const _EdgeFade(top: true),
              const _EdgeFade(top: false),
              widget.child,
            ],
          ),
        ),
      ),
    );
  }
}

class _EdgeFade extends StatelessWidget {
  const _EdgeFade({required this.top});

  final bool top;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top ? 0 : null,
      bottom: top ? null : 0,
      left: 0,
      right: 0,
      height: 140,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: top ? Alignment.topCenter : Alignment.bottomCenter,
              end: top ? Alignment.bottomCenter : Alignment.topCenter,
              colors: [AppColors.bg, AppColors.bg.withValues(alpha: 0)],
            ),
          ),
        ),
      ),
    );
  }
}

class _Particle {
  _Particle(this.pos, this.vel);
  Offset pos;
  Offset vel;
}

class _Field {
  final List<_Particle> particles = [];
  Size size = Size.zero;
  Offset? pointer;
  int lastMicros = 0;
}

class _ConstellationPainter extends CustomPainter {
  _ConstellationPainter(this.ticker, this.field) : super(repaint: ticker);

  final Animation<double> ticker;
  final _Field field;

  static const _linkDist = 130.0;
  static const _pointerDist = 180.0;

  void _init(Size size) {
    final rnd = math.Random(7);
    final count = (size.width * size.height / 14000).clamp(30, 90).toInt();
    field.particles
      ..clear()
      ..addAll(List.generate(count, (_) {
        final angle = rnd.nextDouble() * 2 * math.pi;
        final speed = 10 + rnd.nextDouble() * 16; // px / second
        return _Particle(
          Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
          Offset(math.cos(angle), math.sin(angle)) * speed,
        );
      }));
    field.size = size;
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    if (field.particles.isEmpty || field.size != size) _init(size);

    // Time step.
    final now = DateTime.now().microsecondsSinceEpoch;
    final dt = field.lastMicros == 0
        ? 0.016
        : ((now - field.lastMicros) / 1e6).clamp(0.0, 0.05);
    field.lastMicros = now;

    // Move + bounce.
    for (final p in field.particles) {
      var pos = p.pos + p.vel * dt;
      var vel = p.vel;
      if (pos.dx < 0 || pos.dx > size.width) {
        vel = Offset(-vel.dx, vel.dy);
        pos = Offset(pos.dx.clamp(0, size.width).toDouble(), pos.dy);
      }
      if (pos.dy < 0 || pos.dy > size.height) {
        vel = Offset(vel.dx, -vel.dy);
        pos = Offset(pos.dx, pos.dy.clamp(0, size.height).toDouble());
      }
      p.pos = pos;
      p.vel = vel;
    }

    final line = Paint()..strokeWidth = 1;
    final pts = field.particles;

    // Links between particles.
    for (var i = 0; i < pts.length; i++) {
      for (var j = i + 1; j < pts.length; j++) {
        final d = (pts[i].pos - pts[j].pos).distance;
        if (d < _linkDist) {
          line.color = const Color(0xFF3A3A3A)
              .withValues(alpha: (1 - d / _linkDist) * 0.9);
          canvas.drawLine(pts[i].pos, pts[j].pos, line);
        }
      }
    }

    // Links from pointer + dots.
    final ptr = field.pointer;
    final dot = Paint();
    for (final p in pts) {
      var near = 0.0;
      if (ptr != null) {
        final d = (p.pos - ptr).distance;
        if (d < _pointerDist) {
          near = 1 - d / _pointerDist;
          line.color = AppColors.accent.withValues(alpha: near * 0.6);
          canvas.drawLine(p.pos, ptr, line);
        }
      }
      dot.color = Color.lerp(const Color(0xFF4A4A4A), AppColors.accent, near)!;
      canvas.drawCircle(p.pos, 1.8 + near * 1.6, dot);
    }
  }

  @override
  bool shouldRepaint(covariant _ConstellationPainter old) => false;
}
