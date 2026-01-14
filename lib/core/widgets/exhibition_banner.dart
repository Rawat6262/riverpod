// ============================================
// ENHANCED EVENT BANNER SLIDER
// ============================================
//
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import '../../../core/theme/app_colors.dart';
//
// class EventBannerSlider extends StatefulWidget {
//   final List<Exhibition> upcomingEvents;
//
//   const EventBannerSlider({super.key, required this.upcomingEvents});
//
//   @override
//   State<EventBannerSlider> createState() => _EventBannerSliderState();
// }
//
// class _EventBannerSliderState extends State<EventBannerSlider> {
//   int _currentIndex = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     if (widget.upcomingEvents.isEmpty) return const SizedBox.shrink();
//
//     final List<Exhibition> bannerEvents = widget.upcomingEvents.take(5).toList();
//
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       child: Column(
//         children: [
//           CarouselSlider.builder(
//             itemCount: bannerEvents.length,
//             itemBuilder: (context, index, realIndex) {
//               final event = bannerEvents[index];
//               final imageUrl = event.exhibitionUrl ?? '';
//               final title = event.exhibitionName ?? 'Untitled Exhibition';
//
//               return Container(
//                 width: double.infinity,
//                 margin: EdgeInsets.symmetric(horizontal: 6.w),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(24),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.secondary.withOpacity(0.15),
//                       blurRadius: 20,
//                       offset: const Offset(0, 8),
//                       spreadRadius: -4,
//                     ),
//                   ],
//                 ),
//                 child: Stack(
//                   children: [
//                     /// Image Container
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(24),
//                       child: imageUrl.isNotEmpty
//                           ? Image.network(
//                         imageUrl,
//                         width: double.infinity,
//                         height: double.infinity,
//                         fit: BoxFit.cover,
//                         errorBuilder: (_, __, ___) => Container(
//                           color: AppColors.primary.withOpacity(0.1),
//                           child: Icon(
//                             Icons.image_not_supported_outlined,
//                             size: 48,
//                             color: AppColors.textLight,
//                           ),
//                         ),
//                       )
//                           : Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                             colors: [
//                               AppColors.primary.withOpacity(0.8),
//                               AppColors.secondary.withOpacity(0.8),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     /// Gradient Overlay
//                     Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(24),
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.7),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     /// Content
//                     Positioned(
//                       bottom: 0,
//                       left: 0,
//                       right: 0,
//                       child: Padding(
//                         padding: EdgeInsets.all(20.w),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             /// Featured Badge
//                             Container(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: 12.w,
//                                 vertical: 6.h,
//                               ),
//                               decoration: BoxDecoration(
//                                 color: AppColors.secondary,
//                                 borderRadius: BorderRadius.circular(20),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: AppColors.secondary.withOpacity(0.3),
//                                     blurRadius: 8,
//                                     offset: const Offset(0, 2),
//                                   ),
//                                 ],
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Icon(
//                                     Icons.star_rounded,
//                                     color: Colors.white,
//                                     size: 14,
//                                   ),
//                                   SizedBox(width: 4.w),
//                                   Text(
//                                     'Featured Event',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 11.sp,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             SizedBox(height: 12.h),
//
//                             /// Title
//                             Text(
//                               title,
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w800,
//                                 fontSize: 20.sp,
//                                 letterSpacing: -0.5,
//                                 height: 1.2,
//                               ),
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             SizedBox(height: 8.h),
//
//                             /// Date Info
//                             Row(
//                               children: [
//                                 Icon(
//                                   Icons.calendar_today_rounded,
//                                   color: Colors.white.withOpacity(0.9),
//                                   size: 14,
//                                 ),
//                                 SizedBox(width: 6.w),
//                                 Text(
//                                   _formatDate(event.startingDate),
//                                   style: TextStyle(
//                                     color: Colors.white.withOpacity(0.9),
//                                     fontSize: 13.sp,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//             options: CarouselOptions(
//               height: 220.h,
//               autoPlay: true,
//               autoPlayInterval: const Duration(seconds: 4),
//               autoPlayAnimationDuration: const Duration(milliseconds: 800),
//               enlargeCenterPage: true,
//               viewportFraction: 0.92,
//               onPageChanged: (index, reason) {
//                 setState(() => _currentIndex = index);
//               },
//             ),
//           ),
//           SizedBox(height: 16.h),
//
//           /// Indicator Dots
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: bannerEvents.asMap().entries.map((entry) {
//               return Container(
//                 width: _currentIndex == entry.key ? 24.w : 8.w,
//                 height: 8.h,
//                 margin: EdgeInsets.symmetric(horizontal: 4.w),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(4),
//                   color: _currentIndex == entry.key
//                       ? AppColors.secondary
//                       : AppColors.textLight.withOpacity(0.3),
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }
//
//   String _formatDate(DateTime date) {
//     final months = [
//       'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
//       'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
//     ];
//     return '${months[date.month - 1]} ${date.day}, ${date.year}';
//   }
// }



import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import '../../../core/theme/app_colors.dart';

class EventBannerSlider extends StatefulWidget {
  final List<Exhibition> upcomingEvents;

  const EventBannerSlider({
    super.key,
    required this.upcomingEvents,
  });

  @override
  State<EventBannerSlider> createState() => _EventBannerSliderState();
}

class _EventBannerSliderState extends State<EventBannerSlider> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.upcomingEvents.isEmpty) {
      return const SizedBox.shrink();
    }

    final bannerEvents = widget.upcomingEvents.take(5).toList();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Column(
        children: [
          CarouselSlider.builder(
            itemCount: bannerEvents.length,
            itemBuilder: (context, index, realIndex) {
              final event = bannerEvents[index];
              final imageUrl = event.exhibitionUrl ?? '';
              final title = event.exhibitionName ?? 'Untitled Exhibition';

              return Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 6.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    /// IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: imageUrl.isNotEmpty
                          ? Image.network(
                        imageUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _fallbackImage(),
                      )
                          : _fallbackImage(),
                    ),

                    /// GRADIENT OVERLAY
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.75),
                          ],
                        ),
                      ),
                    ),

                    /// CONTENT
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            /// BADGE
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.secondary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    'Featured Event',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 10.h),

                            /// 🔥 FIXED TITLE (NO OVERFLOW)
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                title,
                                maxLines: 3,
                                softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18.sp,
                                  height: 1.2,
                                  letterSpacing: -0.4,
                                ),
                              ),
                            ),

                            SizedBox(height: 8.h),

                            /// DATE
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_rounded,
                                  color: Colors.white.withOpacity(0.9),
                                  size: 14,
                                ),
                                SizedBox(width: 6.w),
                                Text(
                                  _formatDate(event.startingDate),
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w500,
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
              );
            },
            options: CarouselOptions(
              height: 220.h,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              autoPlayAnimationDuration:
              const Duration(milliseconds: 800),
              enlargeCenterPage: true,
              viewportFraction: 0.92,
              onPageChanged: (index, reason) {
                setState(() => _currentIndex = index);
              },
            ),
          ),

          SizedBox(height: 14.h),

          /// INDICATOR
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: bannerEvents.asMap().entries.map((entry) {
              final isActive = _currentIndex == entry.key;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: isActive ? 24.w : 8.w,
                height: 8.h,
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: isActive
                      ? AppColors.secondary
                      : AppColors.textLight.withOpacity(0.3),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _fallbackImage() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.8),
            AppColors.secondary.withOpacity(0.8),
          ],
        ),
      ),
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 48,
        color: AppColors.textLight,
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

