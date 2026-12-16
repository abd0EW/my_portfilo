import 'package:flutter/material.dart';

import '../../../core/theme.dart';
import '../../../data/portfolio_data.dart';

class HeroTextBlock extends StatefulWidget {
  const HeroTextBlock({
    super.key,
    required this.onProjects,
    required this.onContact,
    required this.titleSize,
    required this.isMobile,
  });

  final VoidCallback onProjects;
  final VoidCallback onContact;
  final double titleSize;
  final bool isMobile;

  @override
  State<HeroTextBlock> createState() => _HeroTextBlockState();
}

class _HeroTextBlockState extends State<HeroTextBlock> {
  bool _hoverPrimary = false;
  bool _hoverSecondary = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Hi, I\'m',
          style: TextStyle(
            fontSize: widget.isMobile ? 17 : 20,
            fontWeight: FontWeight.w500,
            color: AppColors.muted,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Abdulrahman Ramzy',
          style: TextStyle(
            fontSize: widget.titleSize,
            fontWeight: FontWeight.w900,
            height: 1.1,
            letterSpacing: -0.8,
            color: AppColors.text,
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: Text(
            'I help businesses grow and scale by crafting fast, modern mobile apps and responsive websites from a single, clean codebase.',
            style: TextStyle(
              fontSize: widget.isMobile ? 15 : 17,
              height: 1.75,
              color: AppColors.muted,
            ),
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            MouseRegion(
              onEnter: (_) => setState(() => _hoverPrimary = true),
              onExit: (_) => setState(() => _hoverPrimary = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                transform: Matrix4.translationValues(
                  0,
                  _hoverPrimary ? -2 : 0,
                  0,
                ),
                child: ElevatedButton.icon(
                  onPressed: widget.onProjects,
                  icon: const Icon(Icons.arrow_outward_rounded, size: 18),
                  label: const Text(
                    'View Projects',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    foregroundColor: AppColors.bg,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ),
            MouseRegion(
              onEnter: (_) => setState(() => _hoverSecondary = true),
              onExit: (_) => setState(() => _hoverSecondary = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                transform: Matrix4.translationValues(
                  0,
                  _hoverSecondary ? -2 : 0,
                  0,
                ),
                child: OutlinedButton.icon(
                  onPressed: widget.onContact,
                  icon: const Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 17,
                  ),
                  label: const Text(
                    'Let\'s Work Together',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.text,
                    backgroundColor: _hoverSecondary
                        ? AppColors.surface.withValues(alpha: 0.85)
                        : AppColors.surface.withValues(alpha: 0.45),
                    side: BorderSide(
                      color: _hoverSecondary
                          ? AppColors.accent.withValues(alpha: 0.6)
                          : AppColors.border,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 24,
          runSpacing: 12,
          children: [
            const _HeroHighlight(label: 'Mobile & Web Apps'),
            const _HeroHighlight(label: 'Business Growth Focus'),
            _HeroHighlight(label: '${projects.length}+ Delivered Works'),
          ],
        ),
      ],
    );
  }
}

class _HeroHighlight extends StatelessWidget {
  const _HeroHighlight({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 16,
          color: AppColors.accent,
        ),
        const SizedBox(width: 7),
        Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            color: AppColors.muted.withValues(alpha: 0.95),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
