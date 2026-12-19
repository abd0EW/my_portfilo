import 'package:abdulrahman/core/launch.dart';
import 'package:abdulrahman/core/responsive.dart';
import 'package:abdulrahman/core/theme.dart';
import 'package:abdulrahman/data/portfolio_data.dart';
import 'package:abdulrahman/sections/project/projects_section.dart';
import 'package:abdulrahman/sections/project/widget/gallery_page.dart';
import 'package:abdulrahman/widgets/common.dart';
import 'package:flutter/material.dart';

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
                        itemBuilder: (context, i) => GalleryPage(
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
                          child: GalleryArrowButton(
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
                          child: GalleryArrowButton(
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
