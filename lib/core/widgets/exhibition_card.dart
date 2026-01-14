// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:riverpod_sm_practise/core/network/image_builder.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
//
// class ExhibitionCard extends StatelessWidget {
//   final Exhibition event;
//   final VoidCallback? onTap;
//
//   const ExhibitionCard({
//     super.key,
//     required this.event,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         width: 160.w,
//         margin: EdgeInsets.only(right: 12.w),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16.r),
//           color: Colors.white,
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 10,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Image Section
//             ClipRRect(
//               borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
//               child: Stack(
//                 children: [
//                   AspectRatio(
//                     aspectRatio: 4 / 3, // ✅ dynamic height based on width
//                     child: ApiImage(
//                       imageUrl: event.exhibitionUrl ?? '',
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                   Positioned(
//                     top: 8.h,
//                     left: 8.w,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8.r),
//                       ),
//                       child: Column(
//                         children: [
//                           Text(
//                             DateFormat('dd').format(event.startingDate),
//                             style: TextStyle(
//                               fontSize: 16.sp,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.red[400],
//                             ),
//                           ),
//                           Text(
//                             DateFormat('MMM').format(event.startingDate).toUpperCase(),
//                             style: TextStyle(
//                               fontSize: 10.sp,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.red[400],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     top: 8.h,
//                     right: 8.w,
//                     child: Container(
//                       padding: EdgeInsets.all(6.w),
//                       decoration: const BoxDecoration(
//                         color: Colors.white,
//                         shape: BoxShape.circle,
//                       ),
//                       child: Icon(
//                         Icons.bookmark_border,
//                         size: 18.sp,
//                         color: Colors.red[400],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// Text Section
//             Padding(
//               padding: EdgeInsets.all(10.w),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min, // ✅ Let it shrink to content
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     event.exhibitionName,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 13.sp,
//                       height: 1.3,
//                     ),
//                   ),
//                   SizedBox(height: 6.h),
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       Icon(Icons.location_on, size: 12.sp, color: Colors.grey[400]),
//                       SizedBox(width: 4.w),
//                       Expanded(
//                         child: Text(
//                           event.venue,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: TextStyle(
//                             color: Colors.grey[500],
//                             fontSize: 10.sp,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildPlaceholder() {
//     return Container(
//       height: 110.h,
//       color: Colors.grey[200],
//       child: Center(
//         child: Icon(Icons.image, size: 40.sp, color: Colors.grey[400]),
//       ),
//     );
//   }
//
//   Widget _buildErrorWidget() {
//     return Container(
//       height: 110.h,
//       color: Colors.red[50],
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.broken_image, size: 30.sp, color: Colors.red[300]),
//             SizedBox(height: 4.h),
//             Text(
//               'Image not found',
//               style: TextStyle(fontSize: 10.sp, color: Colors.red[600]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// ============================================
// ENHANCED EXHIBITION CARD
// ============================================

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import '../../../core/theme/app_colors.dart';

class ExhibitionCard extends StatelessWidget {
  final Exhibition event;
  final VoidCallback onTap;

  const ExhibitionCard({
    super.key,
    required this.event,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = event.exhibitionUrl ?? '';
    final title = event.exhibitionName ?? 'Untitled Exhibition';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ExhibitionDetailScreen(
              exhibitionId: event.id,
              event: event,
            ),
          ),
        );
      },
      child: Container(
        width: 180.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 4),
              spreadRadius: -2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Image Section
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  child: imageUrl.isNotEmpty
                      ? Image.network(
                    imageUrl,
                    width: double.infinity,
                    height: 140.h,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 140.h,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primary.withOpacity(0.6),
                            AppColors.secondary.withOpacity(0.6),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 40,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      ),
                    ),
                  )
                      : Container(
                    height: 140.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.primary.withOpacity(0.6),
                          AppColors.secondary.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),
                ),

                /// Status Badge
                Positioned(
                  top: 10.h,
                  right: 10.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor().withOpacity(0.95),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: _getStatusColor().withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      _getStatusText(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            /// Content Section
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                        height: 1.3,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),

                    /// Date and Location
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 12,
                          color: AppColors.textLight,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            _formatDate(event.startingDate),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: AppColors.textLight,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getStatusText() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final startDate = DateTime(
      event.startingDate.year,
      event.startingDate.month,
      event.startingDate.day,
    );
    final endDate = DateTime(
      event.endingDate.year,
      event.endingDate.month,
      event.endingDate.day,
    );

    if ((today.isAfter(startDate) || today.isAtSameMomentAs(startDate)) &&
        (today.isBefore(endDate) || today.isAtSameMomentAs(endDate))) {
      return 'LIVE';
    } else if (startDate.isAfter(today)) {
      return 'UPCOMING';
    } else {
      return 'ENDED';
    }
  }

  Color _getStatusColor() {
    final status = _getStatusText();
    switch (status) {
      case 'LIVE':
        return AppColors.secondary;
      case 'UPCOMING':
        return AppColors.primary;
      case 'ENDED':
        return AppColors.textLight;
      default:
        return AppColors.textLight;
    }
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}