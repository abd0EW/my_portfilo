import 'package:flutter/material.dart';
import 'package:abdulrahman/sections/herosectoin/widget/hero_photo_card.dart';
import 'package:abdulrahman/sections/herosectoin/widget/hero_text_block.dart';
import '../../../core/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onProjects,
    required this.onContact,
    this.photoPath,
    this.isAsset = true,
  });

  final VoidCallback onProjects;
  final VoidCallback onContact;
  final String? photoPath;
  final bool isAsset;

  String? get _resolvedPhoto {
    final direct = photoPath?.trim();
    if (direct != null && direct.isNotEmpty) return direct;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = context.isMobile;
    final screenWidth = MediaQuery.sizeOf(context).width;

    final titleSize =
        isMobile ? 36.0 : (screenWidth * 0.042).clamp(40.0, 62.0).toDouble();

    final textBlock = HeroTextBlock(
      onProjects: onProjects,
      onContact: onContact,
      titleSize: titleSize,
      isMobile: isMobile,
    );

    final photoWidget = HeroPhotoCard(
      photoPath: _resolvedPhoto,
      isAsset: isAsset,
      isMobile: isMobile,
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: isMobile ? 104 : 100,
        bottom: isMobile ? 64 : 92,
        left: isMobile ? 20 : 20,
        right: isMobile ? 20 : 20,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      textBlock,
                      const SizedBox(height: 32),
                      photoWidget,
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 7, child: textBlock),
                      const SizedBox(width: 44),
                      Expanded(flex: 5, child: photoWidget),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
