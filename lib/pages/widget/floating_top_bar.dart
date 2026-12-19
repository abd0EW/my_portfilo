import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:abdulrahman/core/theme.dart';
import 'package:abdulrahman/core/widget/brand_name.dart';
import 'package:abdulrahman/widgets/nav_bar.dart';

class FloatingTopBar extends StatelessWidget {
  const FloatingTopBar({
    super.key,
    required this.scrollController,
    required this.idleAnimation,
    required this.screenHeight,
    required this.smoothedDoorProgress,
    required this.barHeight,
    required this.isMobile,
    required this.links,
    required this.onLogoTap,
    required this.onMenuTap,
  });

  final ScrollController scrollController;
  final Animation<double> idleAnimation;
  final double screenHeight;
  final double smoothedDoorProgress;
  final double barHeight;
  final bool isMobile;
  final List<NavLink> links;
  final VoidCallback onLogoTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final safeTop = MediaQuery.paddingOf(context).top;

    // تفتيح خلفية الموقع بدرجة بسيطة
    final navColor = Color.lerp(
      AppColors.accent2,
      Colors.black,
      0.065,
    )!;

    return AnimatedBuilder(
      animation: Listenable.merge([
        scrollController,
        idleAnimation,
      ]),
      builder: (context, child) {
        final s = scrollController.hasClients ? scrollController.offset : 0.0;

        final reveal = Curves.easeOutCubic.transform(
          ((s - screenHeight * 0.75) / (screenHeight * 0.25))
              .clamp(0.0, 1.0)
              .toDouble(),
        );

        final shrink = Curves.easeInOutCubic.transform(
          ((s - screenHeight) / (screenHeight * 0.45))
              .clamp(0.0, 1.0)
              .toDouble(),
        );

        // =========================
        // MOBILE
        // =========================

        if (isMobile) {
          return Positioned(
            left: 14,
            right: 14,
            top: safeTop + 12,
            child: IgnorePointer(
              ignoring: reveal < 0.9,
              child: Opacity(
                opacity: reveal,
                child: Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    color: navColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.06),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 18,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: GestureDetector(
                    onTap: onLogoTap,
                    child: const Directionality(
                      textDirection: TextDirection.ltr,
                      child: BrandName(),
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        // =========================
        // DESKTOP
        // =========================

        final initialWidth = math.min(1000.0, width - 0);
        final floatingWidth = math.min(1000.0, width - 32);

        final currentWidth = lerpDouble(
          initialWidth,
          floatingWidth,
          shrink,
        )!;

        final currentHeight = lerpDouble(
          66,
          56,
          shrink,
        )!;

        final top = safeTop +
            math.min(s - screenHeight, 0.0) +
            lerpDouble(12, 20, shrink)!;

        final radius = lerpDouble(
          22,
          40,
          shrink,
        )!;
        return Positioned(
          top: top,
          left: (width - currentWidth) / 2,
          width: currentWidth,
          height: currentHeight,
          child: IgnorePointer(
            ignoring: reveal < 0.9,
            child: Opacity(
              opacity: reveal,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(radius),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(
                        alpha: shrink * 0.2,
                      ),
                      blurRadius: 25,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(radius),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: 18 * shrink,
                      sigmaY: 18 * shrink,
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: lerpDouble(40, 28, shrink)!,
                      ),
                      decoration: BoxDecoration(
                        color: navColor.withValues(alpha: 0.96),
                        borderRadius: BorderRadius.circular(radius),
                        border: Border.all(
                          color: Colors.white.withValues(
                            alpha: 0.08,
                          ),
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: Row(
                          textDirection: TextDirection.ltr,
                          children: [
                            GestureDetector(
                              onTap: onLogoTap,
                              child: const MouseRegion(
                                cursor: SystemMouseCursors.click,
                                child: Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: BrandName(),
                                ),
                              ),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Row(
                                    textDirection: TextDirection.ltr,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      for (final link in links)
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                          ),
                                          child: InkWell(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            onTap: link.onTap,
                                            child: Text(
                                              link.label,
                                              style: const TextStyle(
                                                color: AppColors.text,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
