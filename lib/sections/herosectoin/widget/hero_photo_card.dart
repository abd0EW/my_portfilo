import 'package:flutter/material.dart';

import '../../../core/theme.dart';

class HeroPhotoCard extends StatelessWidget {
  const HeroPhotoCard({
    super.key,
    required this.photoPath,
    required this.isAsset,
    required this.isMobile,
  });

  final String? photoPath;
  final bool isAsset;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final path = photoPath;

    Widget img;
    if (path == null || path.isEmpty) {
      img = Container(
        color: AppColors.surface,
        alignment: Alignment.center,
        child: const Text(
          'Pass photoPath to HeroSection',
          style: TextStyle(color: AppColors.muted, fontSize: 13),
        ),
      );
    } else if (isAsset) {
      img = Image.asset(
        path,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        errorBuilder: (_, error, ___) => _errorBox('$error'),
      );
    } else {
      img = Image.network(
        path,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
        errorBuilder: (_, error, ___) => _errorBox('Failed to load image'),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(
        aspectRatio: isMobile ? 4 / 3 : 4 / 4.4,
        child: img,
      ),
    );
  }

  Widget _errorBox(String msg) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: Text(
        msg,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.muted, fontSize: 12),
      ),
    );
  }
}
