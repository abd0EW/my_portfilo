import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../core/responsive.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import 'common.dart';

const double kNavHeight = 72;

class NavLink {
  const NavLink(this.label, this.onTap);

  final String label;
  final VoidCallback onTap;
}

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.links,
    required this.onMenu,
    required this.onLogo,
  });

  final List<NavLink> links;
  final VoidCallback onMenu;
  final VoidCallback onLogo;

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          height: kNavHeight,
          decoration: BoxDecoration(
            color: AppColors.bg.withAlpha(200),
            border: Border(
              bottom: BorderSide(color: AppColors.border.withAlpha(140)),
            ),
          ),
          child: ContentWidth(
            child: Row(
              children: [
                GestureDetector(
                  onTap: onLogo,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(11),
                            gradient: const LinearGradient(
                              colors: [AppColors.accent, AppColors.accent2],
                            ),
                          ),
                          child: Text(
                            profile.nameEn.substring(0, 1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          profile.nameEn,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (mobile)
                  IconButton(
                    onPressed: onMenu,
                    icon: const Icon(Icons.menu_rounded),
                    tooltip: 'القائمة',
                  )
                else
                  for (final link in links)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 6),
                      child: TextButton(
                        onPressed: link.onTap,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.muted,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        child: Text(link.label),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
