// import 'package:flutter/material.dart';
// import 'package:abdulrahman/core/theme.dart';

// class AboutPhotoCard extends StatelessWidget {
//   const AboutPhotoCard({
//     super.key,
//     required this.path,
//     required this.isAsset,
//     required this.isMobile,
//   });

//   final String path;
//   final bool isAsset;
//   final bool isMobile;

//   @override
//   Widget build(BuildContext context) {
//     final image = isAsset
//         ? Image.asset(
//             path,
//             fit: BoxFit.cover,
//             alignment: Alignment.topCenter,
//             errorBuilder: (_, __, ___) => const _AboutPhotoFallback(),
//           )
//         : Image.network(
//             path,
//             fit: BoxFit.cover,
//             alignment: Alignment.topCenter,
//             errorBuilder: (_, __, ___) => const _AboutPhotoFallback(),
//           );

//     return ClipRRect(
//       borderRadius: BorderRadius.circular(20),
//       child: Container(
//         decoration: BoxDecoration(
//           color: AppColors.surface,
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(color: AppColors.border),
//         ),
//         child: AspectRatio(
//           aspectRatio: isMobile ? 4 / 3 : 4 / 4.6,
//           child: image,
//         ),
//       ),
//     );
//   }
// }

// class _AboutPhotoFallback extends StatelessWidget {
//   const _AboutPhotoFallback();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: AppColors.surface,
//       alignment: Alignment.center,
//       child: Icon(
//         Icons.person_outline_rounded,
//         size: 48,
//         color: AppColors.muted.withValues(alpha: 0.65),
//       ),
//     );
//   }
// }
