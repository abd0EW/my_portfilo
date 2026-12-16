import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:portfolio/core/responsive.dart';
import 'package:portfolio/core/theme.dart';

class Footer extends StatefulWidget {
  const Footer({
    super.key,
    this.name = 'Abdulrahman Ramzy',
    this.role = 'FLUTTER & WEB DEVELOPER',
  });

  final String name;
  final String role;

  @override
  State<Footer> createState() => _FooterState();
}

class _FooterState extends State<Footer> with SingleTickerProviderStateMixin {
  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  )..repeat();

  Offset? _pointer;
  Size _boxSize = Size.zero;

  @override
  void dispose() {
    _idle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final screenWidth = MediaQuery.sizeOf(context).width;

    final nameSize =
        mobile ? 34.0 : (screenWidth * 0.052).clamp(40.0, 84.0).toDouble();
    final roleSize =
        mobile ? 12.0 : (screenWidth * 0.014).clamp(13.0, 20.0).toDouble();

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Column(
          children: [
            // البلوك الكبير بالاسم والوظيفة بنفس طابع الصورة
            MouseRegion(
              onHover: (e) => setState(() => _pointer = e.localPosition),
              onExit: (_) => setState(() => _pointer = null),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return AnimatedBuilder(
                    animation: _idle,
                    builder: (context, _) {
                      final w = constraints.maxWidth.isFinite
                          ? constraints.maxWidth
                          : screenWidth;
                      final h = mobile ? 150.0 : 210.0;
                      _boxSize = Size(w, h);

                      final t = _idle.value;
                      final spotPos = _pointer ??
                          Offset(
                            w * (0.35 + 0.30 * math.sin(2 * math.pi * t)),
                            h * 0.5,
                          );
                      final spotRadius = math.min(220.0, w * 0.24);

                      final outlinePaint = Paint()
                        ..style = PaintingStyle.stroke
                        ..strokeWidth = 1.4
                        ..color = const Color(0xFF454545);

                      final nameOutline = TextStyle(
                        fontSize: nameSize,
                        fontWeight: FontWeight.w800,
                        height: 1.0,
                        letterSpacing: -0.8,
                        foreground: outlinePaint,
                      );
                      final nameFill = TextStyle(
                        fontSize: nameSize,
                        fontWeight: FontWeight.w800,
                        height: 1.0,
                        letterSpacing: -0.8,
                        color: AppColors.accent,
                      );

                      final roleOutline = TextStyle(
                        fontSize: roleSize,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                        letterSpacing: mobile ? 3.5 : 6.5,
                        foreground: outlinePaint,
                      );
                      final roleFill = TextStyle(
                        fontSize: roleSize,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                        letterSpacing: mobile ? 3.5 : 6.5,
                        color: AppColors.accent,
                      );

                      Widget content(TextStyle nStyle, TextStyle rStyle) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: mobile ? 20 : 40,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(widget.name, style: nStyle),
                              ),
                              const SizedBox(height: 12),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(widget.role, style: rStyle),
                              ),
                            ],
                          ),
                        );
                      }

                      final alignX = _boxSize.width > 0
                          ? ((spotPos.dx / _boxSize.width) * 2 - 1)
                              .clamp(-1.0, 1.0)
                          : 0.0;
                      final alignY = _boxSize.height > 0
                          ? ((spotPos.dy / _boxSize.height) * 2 - 1)
                              .clamp(-1.0, 1.0)
                          : 0.0;

                      return SizedBox(
                        width: w,
                        height: h,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            content(nameOutline, roleOutline),
                            ShaderMask(
                              blendMode: BlendMode.dstIn,
                              shaderCallback: (rect) {
                                return RadialGradient(
                                  center: Alignment(alignX, alignY),
                                  radius: math.max(spotRadius, 1) /
                                      rect.shortestSide,
                                  colors: const [
                                    Colors.white,
                                    Colors.transparent,
                                  ],
                                  stops: const [0.25, 1.0],
                                ).createShader(rect);
                              },
                              child: content(nameFill, roleFill),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
