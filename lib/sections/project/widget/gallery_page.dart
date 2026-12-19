import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({required this.asset, this.fixedWidth});

  final String asset;
  final double? fixedWidth;

  @override
  Widget build(BuildContext context) {
    // صورة طويلة (زي شاشات التطبيق): بتتعرض بحجمها الطبيعي وتتسكرول.
    if (fixedWidth != null) {
      return SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Image.asset(asset, width: fixedWidth, fit: BoxFit.fitWidth),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Image.asset(asset, fit: BoxFit.contain),
    );
  }
}

class GalleryArrowButton extends StatelessWidget {
  const GalleryArrowButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onTap,
      icon: Icon(icon, size: 28),
    );
  }
}
