import 'package:flutter/material.dart';
import 'package:abdulrahman/core/widget/marble_background.dart';
import '../core/launch.dart';
import '../core/responsive.dart';
import '../core/theme.dart';
import '../widgets/common.dart';

const _email = 'ramzyabdulrahman502@gmail.com';
const _phoneDisplay = '+20 155 871 2822';
const _phoneIntl = '201558712822'; // Egypt: 01558712822 -> 20 + 1558712822
const _linkedin = 'https://www.linkedin.com/feed/foryou/';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;

    final tiles = <_ContactTile>[
      _ContactTile(
        icon: Icons.mail_outline_rounded,
        label: 'Email',
        value: _email,
        onTap: () => openUrl('mailto:$_email'),
        delay: const Duration(milliseconds: 0),
      ),
      _ContactTile(
        icon: Icons.chat_bubble_outline_rounded,
        label: 'WhatsApp',
        value: _phoneDisplay,
        onTap: () => openUrl('https://wa.me/$_phoneIntl'),
        delay: const Duration(milliseconds: 120),
      ),
      _ContactTile(
        icon: Icons.phone_outlined,
        label: 'Phone',
        value: _phoneDisplay,
        onTap: () => openUrl('tel:+$_phoneIntl'),
        delay: const Duration(milliseconds: 240),
      ),
      _ContactTile(
        icon: Icons.business_center_outlined,
        label: 'LinkedIn',
        value: 'Connect with me',
        onTap: () => openUrl(_linkedin),
        delay: const Duration(milliseconds: 360),
      ),
    ];

    return Directionality(
      textDirection: TextDirection.ltr,
      child: AmbientBackdrop(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: mobile ? 64 : 100),
          child: ContentWidth(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.border),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.surface.withValues(alpha: 0.92),
                      AppColors.bg.withValues(alpha: 0.96),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Soft accent glow in the corner.
                    Positioned(
                      top: -140,
                      right: -120,
                      child: IgnorePointer(
                        child: Container(
                          width: 420,
                          height: 420,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.accent.withValues(alpha: 0.22),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -160,
                      left: -120,
                      child: IgnorePointer(
                        child: Container(
                          width: 380,
                          height: 380,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.accent2.withValues(alpha: 0.10),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(mobile ? 24 : 56),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SectionTitle(
                            eyebrow: 'CONTACT',
                            title: "Let's work together",
                            subtitle:
                                'Have a project idea or a job opportunity? Send me a message and I will get back to you.',
                          ),
                          SizedBox(height: mobile ? 28 : 40),
                          LayoutBuilder(
                            builder: (context, c) {
                              const gap = 16.0;
                              final cols = mobile ? 1 : 2;
                              final w = (c.maxWidth - gap * (cols - 1)) / cols;
                              return Wrap(
                                spacing: gap,
                                runSpacing: gap,
                                children: [
                                  for (final t in tiles)
                                    SizedBox(width: w, child: t),
                                ],
                              );
                            },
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
      ),
    );
  }
}

class _ContactTile extends StatefulWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.delay = Duration.zero,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final Duration delay;

  @override
  State<_ContactTile> createState() => _ContactTileState();
}

class _ContactTileState extends State<_ContactTile> {
  bool _hovered = false;
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    const accent = AppColors.accent;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: _visible ? 1 : 0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 16 * (1 - t)),
          child: child,
        ),
      ),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.surfaceHigh
                  : AppColors.surface.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color:
                    _hovered ? accent.withValues(alpha: 0.6) : AppColors.border,
              ),
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: _hovered ? 0.22 : 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: AnimatedScale(
                    scale: _hovered ? 1.15 : 1,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutBack,
                    child: Icon(widget.icon, color: accent, size: 22),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12.5,
                          letterSpacing: 0.4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedSlide(
                  offset: _hovered ? const Offset(0.15, -0.15) : Offset.zero,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  child: Icon(
                    Icons.north_east_rounded,
                    size: 20,
                    color: _hovered ? accent : AppColors.muted,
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
