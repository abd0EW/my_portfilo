import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:portfolio/core/theme.dart';
import 'package:portfolio/widgets/nav_bar.dart';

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
    return AnimatedBuilder(
      animation: Listenable.merge([scrollController, idleAnimation]),
      builder: (context, child) {
        final s = scrollController.hasClients ? scrollController.offset : 0.0;
        final k = math.min(s, screenHeight);
        final e = Curves.easeOutCubic.transform(smoothedDoorProgress);
        final navP = ((s - screenHeight * 0.65) / (screenHeight * 0.35))
            .clamp(0.0, 1.0)
            .toDouble();
        final logoP = ((s - screenHeight * 0.75) / (screenHeight * 0.25))
            .clamp(0.0, 1.0)
            .toDouble();

        return Transform.translate(
          offset: Offset(0, -(screenHeight - k)),
          child: Transform.scale(
            scale: 1.08 - 0.08 * e,
            alignment: Alignment.topCenter,
            child: SizedBox(
              height: barHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.bg.withValues(alpha: navP),
                  border: Border(
                    bottom: BorderSide(
                      color: AppColors.border.withValues(alpha: navP),
                    ),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16 : 48,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: logoP > 0.9 ? onLogoTap : null,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: Opacity(
                            opacity: logoP,
                            child: Transform.translate(
                              offset: Offset(0, (1 - logoP) * 10),
                              child: const Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Abdulrahman ',
                                      style: TextStyle(
                                        color: AppColors.text,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'RAMZY',
                                      style: TextStyle(
                                        color: AppColors.accent,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                  ],
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Opacity(
                        opacity: navP,
                        child: isMobile
                            ? IconButton(
                                icon: const Icon(
                                  Icons.menu,
                                  color: AppColors.text,
                                ),
                                onPressed: onMenuTap,
                              )
                            : Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  for (final link in links)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 28,
                                      ),
                                      child: InkWell(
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
                    ],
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
