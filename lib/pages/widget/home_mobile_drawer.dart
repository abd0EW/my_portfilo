import 'package:flutter/material.dart';
import 'package:portfolio/core/theme.dart';
import 'package:portfolio/widgets/nav_bar.dart';

class HomeMobileDrawer extends StatelessWidget {
  const HomeMobileDrawer({
    super.key,
    required this.links,
    required this.onClose,
  });

  final List<NavLink> links;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bg,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final link in links)
              ListTile(
                title: Text(
                  link.label,
                  style: const TextStyle(color: AppColors.text),
                ),
                onTap: () {
                  onClose();
                  link.onTap();
                },
              ),
          ],
        ),
      ),
    );
  }
}
