import 'package:flutter/material.dart';
import 'package:portfolio/core/widget/constellation_background.dart';
import 'package:portfolio/core/widget/dot_grid_background.dart';
import 'package:portfolio/core/widget/marble_background.dart';

import '../core/launch.dart';
import '../core/responsive.dart';
import '../core/theme.dart';
import '../data/portfolio_data.dart';
import '../widgets/common.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = context.isMobile;
    final cols = mobile ? 1 : (context.isTablet ? 2 : 3);

    final rows = <Widget>[];
    for (var i = 0; i < projects.length; i += cols) {
      final slice = projects.skip(i).take(cols).toList();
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
                      ? ProjectCard(project: slice[j])
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ),
      );
    }

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ConstellationBackground(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: mobile ? 64 : 100),
          child: ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionTitle(
                  eyebrow: 'PROJECTS',
                  title: 'Projects',
                  subtitle:
                      'A selection of work I\'ve built. Click any project to see the details.',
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

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      onTap: () => showProjectDialog(context, project),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 10,
            child: Image.asset(
              project.images.first,
              width: double.infinity,
              fit: BoxFit.cover,
              alignment: project.cardAlignment,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.type,
                    style: const TextStyle(
                      color: AppColors.accent2,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    project.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    project.description,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 14.5,
                      height: 1.75,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [for (final t in project.tags) Tag(t)],
                  ),
                  const SizedBox(height: 18),
                  const Row(
                    children: [
                      Text(
                        'عرض التفاصيل',
                        style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward,
                          size: 18, color: AppColors.accent),
                    ],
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

void showProjectDialog(BuildContext context, Project project) {
  showDialog<void>(
    context: context,
    builder: (_) => ProjectDialog(project: project),
  );
}

class ProjectDialog extends StatefulWidget {
  const ProjectDialog({super.key, required this.project});

  final Project project;

  @override
  State<ProjectDialog> createState() => _ProjectDialogState();
}

class _ProjectDialogState extends State<ProjectDialog> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() => _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

  void _previous() => _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final mobile = context.isMobile;
    final count = project.images.length;

    return Dialog(
      backgroundColor: AppColors.surface,
      insetPadding: EdgeInsets.all(mobile ? 12 : 32),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.border),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 920,
          maxHeight: MediaQuery.sizeOf(context).height * 0.9,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: mobile ? 260 : 440,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: ColoredBox(color: AppColors.surfaceHigh),
                    ),
                    Positioned.fill(
                      child: PageView.builder(
                        controller: _controller,
                        itemCount: count,
                        onPageChanged: (i) => setState(() => _index = i),
                        itemBuilder: (context, i) => _GalleryPage(
                          asset: project.images[i],
                          fixedWidth: project.galleryImageWidth,
                        ),
                      ),
                    ),
                    if (count > 1)
                      Positioned(
                        left: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _ArrowButton(
                            icon: Icons.chevron_left_rounded,
                            onTap: _next,
                          ),
                        ),
                      ),
                    if (count > 1)
                      Positioned(
                        right: 8,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _ArrowButton(
                            icon: Icons.chevron_right_rounded,
                            onTap: _previous,
                          ),
                        ),
                      ),
                    if (count > 1)
                      Positioned(
                        bottom: 12,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (var i = 0; i < count; i++)
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 3),
                                width: i == _index ? 22 : 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: i == _index
                                      ? AppColors.accent
                                      : AppColors.muted.withAlpha(120),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                          ],
                        ),
                      ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: IconButton.filledTonal(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                        tooltip: 'إغلاق',
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(mobile ? 22 : 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project.type,
                      style: const TextStyle(
                        color: AppColors.accent2,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      project.title,
                      style: TextStyle(
                        fontSize: mobile ? 24 : 30,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      project.description,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 16,
                        height: 1.9,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [for (final t in project.tags) Tag(t)],
                    ),
                    if (project.liveUrl != null || project.codeUrl != null) ...[
                      const SizedBox(height: 26),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          if (project.liveUrl != null)
                            AppButton(
                              label: 'زيارة المشروع',
                              icon: Icons.open_in_new_rounded,
                              onPressed: () => openUrl(project.liveUrl!),
                            ),
                          if (project.codeUrl != null)
                            AppButton(
                              label: 'الكود المصدري',
                              icon: Icons.code_rounded,
                              filled: false,
                              onPressed: () => openUrl(project.codeUrl!),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GalleryPage extends StatelessWidget {
  const _GalleryPage({required this.asset, this.fixedWidth});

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

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({required this.icon, required this.onTap});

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
