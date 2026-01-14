import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import '../../../core/theme/app_colors.dart';
import 'exhibition_card.dart';

class ExhibitionSection extends StatelessWidget {
  final String title;
  final List<Exhibition> events;
  final VoidCallback onViewAll;

  const ExhibitionSection({
    super.key,
    required this.title,
    required this.events,
    required this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Section Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                      letterSpacing: -0.5,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    '${events.length} exhibitions',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textLight,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onViewAll,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.secondary.withOpacity(0.1),
                          AppColors.secondary.withOpacity(0.15),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.secondary.withOpacity(0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.secondary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.3,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.secondary,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),

          /// Horizontal List
          SizedBox(
            height: 240.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: events.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(
                    right: index == events.length - 1 ? 0 : 16.w,
                  ),
                  child: ExhibitionCard(
                    event: events[index],
                    onTap: () {
                      // Handle navigation
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'exhibition_card.dart';
//
// class ExhibitionSection extends StatelessWidget {
//   final String title;
//   final List<Exhibition> events;
//   final VoidCallback onViewAll; // ✅ added callback
//
//   const ExhibitionSection({
//     super.key,
//     required this.title,
//     required this.events,
//     required this.onViewAll,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     if (events.isEmpty) return const SizedBox.shrink();
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: 16.h),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             TextButton(
//               onPressed: onViewAll,
//               child: Text(
//                 "View All",
//                 style: TextStyle(
//                   fontSize: 13.sp,
//                   color: Colors.blueAccent,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         SizedBox(height: 8.h),
//         SizedBox(
//           height: 200.h,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: events.length,
//             itemBuilder: (_, index) => ExhibitionCard(event: events[index], onTap: () {  },),
//           ),
//         ),
//       ],
//     );
//   }
// }
