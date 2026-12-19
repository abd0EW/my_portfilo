import 'package:flutter/material.dart';
import 'package:abdulrahman/core/responsive.dart';
import 'package:abdulrahman/core/theme.dart';
import 'package:abdulrahman/core/widget/constellation_background.dart';
import 'package:abdulrahman/data/portfolio_data.dart';
import 'package:abdulrahman/sections/about/widget/about_photo_card.dart';
import 'package:abdulrahman/sections/about/widget/about_skills_card.dart';
import 'package:abdulrahman/sections/about/widget/about_stat_card.dart';
import 'package:abdulrahman/widgets/common.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({
    super.key,
    this.photoPath,
    this.isAsset = true,
    this.aboutText,
  });

  final String? photoPath;
  final bool isAsset;
  final String? aboutText;

  static const String defaultEnglishAbout =
      'I am a cross-platform Flutter and web developer focused on helping businesses grow through reliable mobile apps and responsive websites. I turn product ideas into clean, scalable digital experiences built for real users and measurable business results.';

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final hasPhoto = photoPath != null && photoPath!.trim().isNotEmpty;
    final resolvedAbout = (aboutText != null && aboutText!.trim().isNotEmpty)
        ? aboutText!.trim()
        : defaultEnglishAbout;

    final aboutColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          resolvedAbout,
          style: TextStyle(
            fontSize: mobile ? 15.5 : 17,
            height: 1.85,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            AboutStatCard(
              value: '${projects.length}+',
              label: 'Projects Built',
            ),
            AboutStatCard(
              value: '${certificates.length}+',
              label: 'Certificates',
            ),
          ],
        ),
      ],
    );

    const skillsCard = AboutSkillsCard();

    final Widget bodyContent;
    if (hasPhoto) {
      final photoCard = AboutPhotoCard(
        path: photoPath!.trim(),
        isAsset: isAsset,
        isMobile: mobile,
      );

      if (mobile) {
        bodyContent = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            photoCard,
            const SizedBox(height: 28),
            aboutColumn,
            const SizedBox(height: 28),
            skillsCard,
          ],
        );
      } else {
        bodyContent = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 270, child: photoCard),
            const SizedBox(width: 40),
            Expanded(flex: 5, child: aboutColumn),
            const SizedBox(width: 36),
            const Expanded(flex: 5, child: skillsCard),
          ],
        );
      }
    } else if (mobile) {
      bodyContent = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          aboutColumn,
          const SizedBox(height: 28),
          skillsCard,
        ],
      );
    } else {
      bodyContent = Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 6, child: aboutColumn),
          const SizedBox(width: 56),
          const Expanded(flex: 5, child: skillsCard),
        ],
      );
    }

    return ConstellationBackground(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          vertical: mobile ? 68 : 104,
          horizontal: mobile ? 20 : 40,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1240),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionTitle(
                    eyebrow: 'ABOUT',
                    title: 'About Me',
                  ),
                  SizedBox(height: mobile ? 28 : 44),
                  bodyContent,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
