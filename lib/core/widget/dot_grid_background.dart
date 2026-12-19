import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:abdulrahman/core/theme.dart';

class DotGridBackground extends StatefulWidget {
  const DotGridBackground({super.key, required this.child});

  final Widget child;

  @override
  State<DotGridBackground> createState() => _DotGridBackgroundState();
}

class _DotGridBackgroundState extends State<DotGridBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 16),
  )..repeat();

  final _glow = _GlowState();

  @override
  void dispose() {
    _idle.dispose();
    super.dispose();
  }

  void _onPointer(PointerEvent e) {
    _glow.pointer = e.localPosition;
    _glow.lastTouch = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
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
                  painter: _DotGridPainter(idle: _idle, glow: _glow),
                ),
              ),
            ),
            // Fade the top and bottom edges into the page background.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 140,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.bg, AppColors.bg.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 140,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [AppColors.bg, AppColors.bg.withValues(alpha: 0)],
                    ),
                  ),
                ),
              ),
            ),
            widget.child,
          ],
        ),
      ),
    );
  }
}

class _GlowState {
  Offset? pointer;
  DateTime lastTouch = DateTime.fromMillisecondsSinceEpoch(0);
  Offset? pos; // smoothed position
}

class _DotGridPainter extends CustomPainter {
  _DotGridPainter({required this.idle, required this.glow})
      : super(repaint: idle);

  final Animation<double> idle;
  final _GlowState glow;

  static const _gap = 28.0;

  Size _cachedSize = Size.zero;
  Float32List _points = Float32List(0);

  void _buildPoints(Size size) {
    if (size == _cachedSize) return;
    _cachedSize = size;
    final list = <double>[];
    for (double x = _gap / 2; x < size.width; x += _gap) {
      for (double y = _gap / 2; y < size.height; y += _gap) {
        list
          ..add(x)
          ..add(y);
      }
    }
    _points = Float32List.fromList(list);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    _buildPoints(size);

    // Target position: pointer if it moved recently, otherwise a drifting path.
    final active = glow.pointer != null &&
        DateTime.now().difference(glow.lastTouch) <
            const Duration(milliseconds: 2500);
    final v = idle.value;
    final target = active
        ? glow.pointer!
        : Offset(
            size.width * (0.5 + 0.32 * math.sin(2 * math.pi * v)),
            size.height * (0.5 + 0.30 * math.sin(4 * math.pi * v)),
          );
    final pos =
        glow.pos == null ? target : Offset.lerp(glow.pos, target, 0.10)!;
    glow.pos = pos;

    final radius = math.min(300.0, size.width * 0.38);

    // 1) Soft glow.
    final glowRect = Rect.fromCircle(center: pos, radius: radius * 1.6);
    canvas.drawCircle(
      pos,
      radius * 1.6,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.accent.withValues(alpha: 0.10),
            Colors.transparent,
          ],
        ).createShader(glowRect),
    );

    // 2) Base dots (one draw call).
    canvas.drawRawPoints(
      PointMode.points,
      _points,
      Paint()
        ..color = const Color(0xFF242424)
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );

    // 3) Highlighted dots near the glow.
    final hi = Paint();
    final minX = math.max(0.0, pos.dx - radius);
    final maxX = math.min(size.width, pos.dx + radius);
    final minY = math.max(0.0, pos.dy - radius);
    final maxY = math.min(size.height, pos.dy + radius);

    final startX = (minX / _gap).floor() * _gap + _gap / 2;
    final startY = (minY / _gap).floor() * _gap + _gap / 2;

    for (double x = startX; x <= maxX; x += _gap) {
      for (double y = startY; y <= maxY; y += _gap) {
        final d = (Offset(x, y) - pos).distance;
        if (d >= radius) continue;
        final f = math.pow(1 - d / radius, 2).toDouble();
        hi.color = AppColors.accent.withValues(alpha: 0.15 + 0.75 * f);
        canvas.drawCircle(Offset(x, y), 1.1 + 1.4 * f, hi);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotGridPainter old) => false;
}
