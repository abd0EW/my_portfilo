import 'package:abdulrahman/pages/widget/hover_card.dart';
import 'package:flutter/material.dart';
import 'package:abdulrahman/core/widget/constellation_background.dart';
import 'package:abdulrahman/core/widget/dot_grid_background.dart';
import 'package:abdulrahman/core/widget/marble_background.dart';

import '../../core/responsive.dart';
import '../../core/theme.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common.dart';

class CertificatesSection extends StatelessWidget {
  const CertificatesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final cols = mobile ? 1 : 2;

    final rows = <Widget>[];
    for (var i = 0; i < certificates.length; i += cols) {
      final slice = certificates.skip(i).take(cols).toList();
      if (i > 0) rows.add(const SizedBox(height: 24));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var j = 0; j < cols; j++) ...[
                if (j > 0) const SizedBox(width: 24),
                Expanded(
                  child: j < slice.length
                      ? _CertificateCard(
                          certificate: slice[j],
                          index: i + j,
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
      );
    }

    // Force LTR so the whole section is left-aligned (English content).
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AmbientBackdrop(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: mobile ? 64 : 100),
          child: ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(
                  eyebrow: 'CREDENTIALS',
                  title: 'Certificates',
                  subtitle: 'Click any certificate to view it in full size.',
                ),
                SizedBox(height: mobile ? 28 : 44),
                ...rows,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CertificateCard extends StatelessWidget {
  const _CertificateCard({
    required this.certificate,
    required this.index,
  });

  final Certificate certificate;
  final int index;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      onTap: () => _showZoom(context, certificate.image),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image fills the full card width, height follows the image ratio.
          Image.asset(
            certificate.image,
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    certificate.title,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    certificate.subtitle,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: AppColors.accent2,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    certificate.issuer,
                    textAlign: TextAlign.left,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 13.5,
                      height: 1.6,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: _PeriodBadge(
                      text: certificate.period,
                      delay: Duration(milliseconds: 150 * index),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pill-shaped date badge with an entrance animation (fade + slide up)
/// and a hover animation (icon scales up, background and glow intensify).
class _PeriodBadge extends StatefulWidget {
  const _PeriodBadge({
    required this.text,
    this.delay = Duration.zero,
  });

  final String text;
  final Duration delay;

  @override
  State<_PeriodBadge> createState() => _PeriodBadgeState();
}

class _PeriodBadgeState extends State<_PeriodBadge> {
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
    final color = AppColors.accent.withValues(alpha: 0.9);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: _visible ? 1 : 0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - t)),
          child: child,
        ),
      ),
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: _hovered ? 0.18 : 0.10),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: color.withValues(alpha: _hovered ? 1 : 0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.2 : 1,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutBack,
                child: Icon(
                  Icons.calendar_month_rounded,
                  size: 16,
                  color: color,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.text,
                style: TextStyle(
                  color: color,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showZoom(BuildContext context, String asset) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => Directionality(
      textDirection: TextDirection.ltr,
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(asset, fit: BoxFit.contain),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton.filledTonal(
                onPressed: () => Navigator.of(dialogContext).pop(),
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Close',
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

@override
Widget build(BuildContext context) {
  final mobile = context.isMobile;
  final cols = mobile ? 1 : 2;

  final rows = <Widget>[];
  for (var i = 0; i < certificates.length; i += cols) {
    final slice = certificates.skip(i).take(cols).toList();
    if (i > 0) rows.add(const SizedBox(height: 24));
    rows.add(
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var j = 0; j < cols; j++) ...[
              if (j > 0) const SizedBox(width: 24),
              Expanded(
                child: j < slice.length
                    ? _CertificateCard(
                        certificate: slice[j],
                        index: i + j,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  return Padding(
    padding: EdgeInsets.symmetric(vertical: mobile ? 64 : 100),
    child: ContentWidth(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            eyebrow: 'CREDENTIALS',
            title: 'Certificates',
            subtitle: 'Click any certificate to view it in full size.',
          ),
          SizedBox(height: mobile ? 28 : 44),
          ...rows,
        ],
      ),
    ),
  );
}
