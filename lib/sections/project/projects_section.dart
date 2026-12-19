import 'package:abdulrahman/sections/project/widget/project_card.dart';
import 'package:abdulrahman/sections/project/widget/project_dialog.dart';
import 'package:flutter/material.dart';
import 'package:abdulrahman/core/widget/constellation_background.dart';
import '../../core/responsive.dart';
import '../../data/portfolio_data.dart';
import '../../widgets/common.dart';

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

void showProjectDialog(BuildContext context, Project project) {
  showDialog<void>(
    context: context,
    builder: (_) => ProjectDialog(project: project),
  );
}
