import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:abdulrahman/core/theme.dart';

class SplashDoorsOverlay extends StatelessWidget {
  const SplashDoorsOverlay({
    super.key,
    required this.scrollController,
    required this.idleAnimation,
    required this.introAnimation,
    required this.screenSize,
    required this.pointer,
    required this.lastTouch,
  });

  final ScrollController scrollController;
  final Animation<double> idleAnimation;
  final Animation<double> introAnimation;
  final Size screenSize;
  final Offset? pointer;
  final DateTime lastTouch;

  @override
  Widget build(BuildContext context) {
    final w = screenSize.width;
    final h = screenSize.height;

    final fs = (w * 0.13).clamp(44.0, 190.0).toDouble();
    final baseRadius = math.min(230.0, w * 0.34);

    TextStyle base(double spacing) => TextStyle(
          fontSize: fs,
          fontWeight: FontWeight.w800,
          height: 0.95,
          letterSpacing: spacing,
          decoration: TextDecoration.none,
        );

    Widget nameLayer(TextStyle first, TextStyle second) {
      return SizedBox.expand(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w * 0.05),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Abdulrahman', style: first),
                  Text('Ramzy', style: second),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = const Color(0xFF3A3A3A);

    final outlineFirst = base(-fs * 0.03).copyWith(foreground: outlinePaint);
    final outlineSecond = base(fs * 0.06).copyWith(foreground: outlinePaint);
    final fillFirst = base(-fs * 0.03).copyWith(color: AppColors.accent2);
    final fillSecond = base(fs * 0.06).copyWith(color: AppColors.accent2);

    Widget splashLayer(Offset pos, double radius, double introT) {
      return SizedBox(
        width: w,
        height: h,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const ColoredBox(color: AppColors.bg),
              CustomPaint(painter: _DotGridPainter()),
              Positioned(
                left: pos.dx - radius * 1.6,
                top: pos.dy - radius * 1.6,
                width: radius * 3.2,
                height: radius * 3.2,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.accent.withValues(alpha: 0.10),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              Opacity(
                opacity: introT,
                child: nameLayer(outlineFirst, outlineSecond),
              ),
              ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (rect) {
                  return RadialGradient(
                    center: Alignment(
                      (pos.dx / rect.width) * 2 - 1,
                      (pos.dy / rect.height) * 2 - 1,
                    ),
                    radius: math.max(radius, 1) / rect.shortestSide,
                    colors: const [Colors.white, Colors.transparent],
                    stops: const [0.35, 1.0],
                  ).createShader(rect);
                },
                child: nameLayer(fillFirst, fillSecond),
              ),
            ],
          ),
        ),
      );
    }

    return AnimatedBuilder(
      animation:
          Listenable.merge([scrollController, idleAnimation, introAnimation]),
      builder: (context, _) {
        final s = scrollController.hasClients ? scrollController.offset : 0.0;
        final p = (s / h).clamp(0.0, 1.0).toDouble();
        if (p >= 1) return const SizedBox.shrink();

        final dp = Curves.easeInOutCubic.transform(
          (s / (h * 0.9)).clamp(0.0, 1.0).toDouble(),
        );
        final introT = Curves.easeOutCubic.transform(introAnimation.value);

        final active = pointer != null &&
            DateTime.now().difference(lastTouch) <
                const Duration(milliseconds: 2500);
        final v = idleAnimation.value;
        final pos = active
            ? pointer!
            : Offset(
                w * (0.5 + 0.30 * math.sin(2 * math.pi * v)),
                h * (0.5 + 0.10 * math.sin(4 * math.pi * v)),
              );
        final radius = baseRadius * introT;
        final shift = dp * w / 2;

        Widget door({required bool left}) {
          return Positioned(
            left: left ? 0 : null,
            right: left ? null : 0,
            top: 0,
            bottom: 0,
            width: w / 2,
            child: Transform.translate(
              offset: Offset(left ? -shift : shift, 0),
              child: ClipRect(
                child: OverflowBox(
                  alignment:
                      left ? Alignment.centerLeft : Alignment.centerRight,
                  minWidth: w,
                  maxWidth: w,
                  minHeight: h,
                  maxHeight: h,
                  child: splashLayer(pos, radius, introT),
                ),
              ),
            ),
          );
        }

        return SizedBox.expand(
          child: IgnorePointer(
            child: Stack(
              children: [
                door(left: true),
                door(left: false),
                Positioned(
                  bottom: 32,
                  left: 0,
                  right: 0,
                  child: Opacity(
                    opacity: (introT - p * 8).clamp(0.0, 1.0).toDouble(),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'scroll',
                          style: TextStyle(
                            color: AppColors.muted,
                            fontSize: 13,
                            letterSpacing: 4,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.none,
                          ),
                        ),
                        SizedBox(height: 4),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.accent,
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF242424);
    const gap = 28.0;
    for (double x = gap / 2; x < size.width; x += gap) {
      for (double y = gap / 2; y < size.height; y += gap) {
        canvas.drawCircle(Offset(x, y), 1.1, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
