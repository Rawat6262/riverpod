// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import '../../../core/theme/app_colors.dart';
//
// class AllEventsScreen extends StatefulWidget {
//   final String title;
//   final List<Exhibition> events;
//
//   const AllEventsScreen({
//     super.key,
//     required this.title,
//     required this.events,
//   });
//
//   @override
//   State<AllEventsScreen> createState() => _AllEventsScreenState();
// }
//
// class _AllEventsScreenState extends State<AllEventsScreen> {
//   bool _isGridView = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//
//       /// Modern App Bar
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 AppColors.primary,
//                 AppColors.primary.withOpacity(0.9),
//                 AppColors.secondary,
//               ],
//             ),
//           ),
//         ),
//         leading: IconButton(
//           icon: Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: const Icon(
//               Icons.arrow_back_ios_new_rounded,
//               color: Colors.white,
//               size: 20,
//             ),
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               widget.title,
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 18.sp,
//                 fontWeight: FontWeight.w700,
//               ),
//             ),
//             Text(
//               '${widget.events.length} exhibitions',
//               style: TextStyle(
//                 color: Colors.white.withOpacity(0.8),
//                 fontSize: 12.sp,
//                 fontWeight: FontWeight.w400,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             icon: Container(
//               padding: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Icon(
//                 _isGridView
//                     ? Icons.view_list_rounded
//                     : Icons.grid_view_rounded,
//                 color: Colors.white,
//                 size: 20,
//               ),
//             ),
//             onPressed: () {
//               setState(() => _isGridView = !_isGridView);
//             },
//           ),
//           SizedBox(width: 8.w),
//         ],
//       ),
//
//       body: widget.events.isEmpty
//           ? Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.event_busy_rounded,
//               size: 80,
//               color: AppColors.textLight.withOpacity(0.5),
//             ),
//             SizedBox(height: 16.h),
//             Text(
//               'No ${widget.title} found',
//               style: TextStyle(
//                 fontSize: 16.sp,
//                 color: AppColors.textLight,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       )
//           : Padding(
//         padding: EdgeInsets.all(16.w),
//         child: _isGridView ? _buildGridView() : _buildListView(),
//       ),
//     );
//   }
//
//   Widget _buildGridView() {
//     return GridView.builder(
//       physics: const BouncingScrollPhysics(),
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         mainAxisSpacing: 16.h,
//         crossAxisSpacing: 16.w,
//         childAspectRatio: 0.70, // Adjusted for better proportions
//       ),
//       itemCount: widget.events.length,
//       itemBuilder: (_, index) => _buildGridCard(widget.events[index]),
//     );
//   }
//
//   Widget _buildGridCard(Exhibition event) {
//     final imageUrl = event.exhibitionUrl ?? '';
//     final title = event.exhibitionName ?? 'Untitled Exhibition';
//
//     return GestureDetector(
//       onTap: () {
//         // Navigate to detail screen
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(20),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.08),
//               blurRadius: 16,
//               offset: const Offset(0, 4),
//               spreadRadius: -2,
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// Image Section with Fixed Aspect Ratio
//             AspectRatio(
//               aspectRatio: 1.2, // Consistent aspect ratio
//               child: Stack(
//                 children: [
//                   ClipRRect(
//                     borderRadius: const BorderRadius.only(
//                       topLeft: Radius.circular(20),
//                       topRight: Radius.circular(20),
//                     ),
//                     child: imageUrl.isNotEmpty
//                         ? Image.network(
//                       imageUrl,
//                       width: double.infinity,
//                       height: double.infinity,
//                       fit: BoxFit.cover,
//                       loadingBuilder: (context, child, loadingProgress) {
//                         if (loadingProgress == null) return child;
//                         return Container(
//                           color: Colors.grey[200],
//                           child: Center(
//                             child: CircularProgressIndicator(
//                               value: loadingProgress.expectedTotalBytes !=
//                                   null
//                                   ? loadingProgress
//                                   .cumulativeBytesLoaded /
//                                   loadingProgress.expectedTotalBytes!
//                                   : null,
//                               strokeWidth: 2,
//                               valueColor:
//                               AlwaysStoppedAnimation<Color>(
//                                 AppColors.secondary,
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                       errorBuilder: (_, __, ___) => _fallbackImage(),
//                     )
//                         : _fallbackImage(),
//                   ),
//
//                   /// Status Badge - Fixed positioning
//                   Positioned(
//                     top: 8,
//                     right: 8,
//                     child: Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: 10.w,
//                         vertical: 5.h,
//                       ),
//                       decoration: BoxDecoration(
//                         color: _getStatusColor(event).withOpacity(0.95),
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: _getStatusColor(event).withOpacity(0.4),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Text(
//                         _getStatusText(event),
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 10.sp,
//                           fontWeight: FontWeight.w700,
//                           letterSpacing: 0.5,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// Content Section - Fixed height
//             Expanded(
//               child: Padding(
//                 padding: EdgeInsets.all(12.w),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     /// Title
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.textDark,
//                         height: 1.3,
//                       ),
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//
//                     SizedBox(height: 4.h),
//
//                     /// Location (if available)
//                     if (event.exhibitionAddress != null && event.exhibitionAddress!.isNotEmpty)
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.location_on_outlined,
//                             size: 12,
//                             color: AppColors.textLight,
//                           ),
//                           SizedBox(width: 4.w),
//                           Expanded(
//                             child: Text(
//                               event.exhibitionAddress !,
//                               style: TextStyle(
//                                 fontSize: 10.sp,
//                                 color: AppColors.textLight,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                     const Spacer(),
//
//                     /// Date - Always visible at bottom
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.calendar_today_rounded,
//                           size: 11,
//                           color: AppColors.textLight,
//                         ),
//                         SizedBox(width: 4.w),
//                         Expanded(
//                           child: Text(
//                             _formatDate(event.startingDate),
//                             style: TextStyle(
//                               fontSize: 10.sp,
//                               color: AppColors.textLight,
//                               fontWeight: FontWeight.w600,
//                             ),
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildListView() {
//     return ListView.builder(
//       physics: const BouncingScrollPhysics(),
//       itemCount: widget.events.length,
//       itemBuilder: (_, index) {
//         final event = widget.events[index];
//         final imageUrl = event.exhibitionUrl ?? '';
//         final title = event.exhibitionName ?? 'Untitled Exhibition';
//
//         return Container(
//           margin: EdgeInsets.only(bottom: 16.h),
//           height: 120.h,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.06),
//                 blurRadius: 16,
//                 offset: const Offset(0, 4),
//                 spreadRadius: -2,
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               /// Image with Fixed Width
//               ClipRRect(
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(20),
//                   bottomLeft: Radius.circular(20),
//                 ),
//                 child: imageUrl.isNotEmpty
//                     ? Image.network(
//                   imageUrl,
//                   width: 120.w,
//                   height: double.infinity,
//                   fit: BoxFit.cover,
//                   loadingBuilder: (context, child, loadingProgress) {
//                     if (loadingProgress == null) return child;
//                     return Container(
//                       width: 120.w,
//                       color: Colors.grey[200],
//                       child: Center(
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           valueColor: AlwaysStoppedAnimation<Color>(
//                             AppColors.secondary,
//                           ),
//                         ),
//                       ),
//                     );
//                   },
//                   errorBuilder: (_, __, ___) => Container(
//                     width: 120.w,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColors.primary.withOpacity(0.6),
//                           AppColors.secondary.withOpacity(0.6),
//                         ],
//                       ),
//                     ),
//                     child: Icon(
//                       Icons.image_not_supported_outlined,
//                       color: Colors.white.withOpacity(0.7),
//                     ),
//                   ),
//                 )
//                     : Container(
//                   width: 120.w,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         AppColors.primary.withOpacity(0.6),
//                         AppColors.secondary.withOpacity(0.6),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//
//               /// Content
//               Expanded(
//                 child: Padding(
//                   padding: EdgeInsets.all(12.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                              children: [
//                           Text(
//                             title,
//                             style: TextStyle(
//                               fontSize: 15.sp,
//                               fontWeight: FontWeight.w700,
//                               color: AppColors.textDark,
//                             ),
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                           SizedBox(height: 4.h),
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                               horizontal: 8.w,
//                               vertical: 3.h,
//                             ),
//                             decoration: BoxDecoration(
//                               color: _getStatusColor(event).withOpacity(0.15),
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             child: Text(
//                               _getStatusText(event),
//                               style: TextStyle(
//                                 color: _getStatusColor(event),
//                                 fontSize: 9.sp,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.calendar_today_rounded,
//                             size: 12,
//                             color: AppColors.textLight,
//                           ),
//                           SizedBox(width: 6.w),
//                           Expanded(
//                             child: Text(
//                               _formatDate(event.startingDate),
//                               style: TextStyle(
//                                 fontSize: 11.sp,
//                                 color: AppColors.textLight,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Widget _fallbackImage() {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             AppColors.primary.withOpacity(0.6),
//             AppColors.secondary.withOpacity(0.6),
//           ],
//         ),
//       ),
//       child: Center(
//         child: Icon(
//           Icons.image_not_supported_outlined,
//           size: 40,
//           color: Colors.white.withOpacity(0.7),
//         ),
//       ),
//     );
//   }
//
//   String _getStatusText(Exhibition event) {
//     final now = DateTime.now();
//     final today = DateTime(now.year, now.month, now.day);
//     final startDate = DateTime(
//       event.startingDate.year,
//       event.startingDate.month,
//       event.startingDate.day,
//     );
//     final endDate = DateTime(
//       event.endingDate.year,
//       event.endingDate.month,
//       event.endingDate.day,
//     );
//
//     if ((today.isAfter(startDate) || today.isAtSameMomentAs(startDate)) &&
//         (today.isBefore(endDate) || today.isAtSameMomentAs(endDate))) {
//       return 'LIVE';
//     } else if (startDate.isAfter(today)) {
//       return 'UPCOMING';
//     } else {
//       return 'ENDED';
//     }
//   }
//
//   Color _getStatusColor(Exhibition event) {
//     final status = _getStatusText(event);
//     switch (status) {
//       case 'LIVE':
//         return AppColors.secondary;
//       case 'UPCOMING':
//         return AppColors.primary;
//       case 'ENDED':
//         return AppColors.textLight;
//       default:
//         return AppColors.textLight;
//     }
//   }
//
//   String _formatDate(DateTime date) {
//     final months = [
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec'
//     ];
//     return '${months[date.month - 1]} ${date.day}, ${date.year}';
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_detail_screen.dart';
import '../../../core/theme/app_colors.dart';

class AllEventsScreen extends StatefulWidget {
  final String title;
  final List<Exhibition> events;

  const AllEventsScreen({
    super.key,
    required this.title,
    required this.events,
  });

  @override
  State<AllEventsScreen> createState() => _AllEventsScreenState();
}

class _AllEventsScreenState extends State<AllEventsScreen> {
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary,
                AppColors.secondary,
              ],
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isGridView ? Icons.view_list : Icons.grid_view,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() => _isGridView = !_isGridView);
            },
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: _isGridView ? _buildGridView() : _buildListView(),
      ),
    );
  }

  // ================= GRID VIEW =================

  Widget _buildGridView() {
    return GridView.builder(
      itemCount: widget.events.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.70,
      ),
      itemBuilder: (_, index) {
        final event = widget.events[index];
        return _buildGridCard(event);
      },
    );
  }

  Widget _buildGridCard(Exhibition event) {
    final imageUrl = event.exhibitionUrl ?? '';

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
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: imageUrl.isNotEmpty
                  ? Image.network(
                imageUrl,
                height: 140.h,
                width: double.infinity,
                fit: BoxFit.cover,
              )
                  : _fallbackImage(),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.exhibitionName ?? 'Untitled Exhibition',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today, size: 12),
                        SizedBox(width: 4.w),
                        Text(
                          _formatDate(event.startingDate),
                          style: TextStyle(fontSize: 11.sp),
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

  // ================= LIST VIEW =================

  Widget _buildListView() {
    return ListView.builder(
      itemCount: widget.events.length,
      itemBuilder: (_, index) {
        final event = widget.events[index];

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
            margin: EdgeInsets.only(bottom: 16.h),
            height: 120.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(20)),
                  child: Image.network(
                    event.exhibitionUrl ?? '',
                    width: 120.w,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _fallbackImage(),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          event.exhibitionName ?? 'Untitled Exhibition',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          _formatDate(event.startingDate),
                          style: TextStyle(fontSize: 11.sp),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ================= HELPERS =================

  Widget _fallbackImage() {
    return Container(
      height: 140.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.6),
            AppColors.secondary.withOpacity(0.6),
          ],
        ),
      ),
      child: const Icon(Icons.image_not_supported, color: Colors.white),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan','Feb','Mar','Apr','May','Jun',
      'Jul','Aug','Sep','Oct','Nov','Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
