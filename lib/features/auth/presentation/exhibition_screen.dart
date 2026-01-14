import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibition_banner.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/exhibition_section.dart';
import '../viewmodel/exhibition_viewmodel.dart';
import 'all_events_screen.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _headerController;
  late Animation<double> _headerAnimation;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    _headerController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _headerAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeOut),
    );

    _headerController.forward();

    Future.microtask(
          () => ref.read(exhibitionProvider.notifier).fetchExhibitions(),
    );
  }

  @override
  void dispose() {
    _headerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(exhibitionProvider);
    final vm = ref.read(exhibitionProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [
          /// Fixed Modern App Bar
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary,
                  AppColors.primary.withOpacity(0.9),
                  AppColors.secondary,
                ],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: FadeTransition(
                  opacity: _headerAnimation,
                  child: Row(
                    children: [
                      /// Menu Button
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.menu_rounded, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),

                      const Spacer(),

                      /// Location Info
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.location_on,
                                color: Colors.white.withOpacity(0.9),
                                size: 14,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'Current Location',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'New York, U.S.A',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),

                      /// Notification Button
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: Stack(
                            children: [
                              const Icon(Icons.notifications_none_rounded, color: Colors.white),
                              Positioned(
                                right: 0,
                                top: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 1.5),
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 8,
                                    minHeight: 8,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          onPressed: () {},
                        ),
                      ),

                      SizedBox(width: 8.w),

                      /// Profile Button
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(Icons.person_rounded, color: AppColors.primary),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// Scrollable Content
          Expanded(
            child: state.isLoading
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.secondary,
                    ),
                    strokeWidth: 3,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Loading exhibitions...',
                    style: TextStyle(
                      color: AppColors.textLight,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            )
                : state.error != null
                ? Center(
              child: Padding(
                padding: EdgeInsets.all(32.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: AppColors.secondary,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Oops! Something went wrong',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      state.error!,
                      style: TextStyle(
                        color: AppColors.textLight,
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    ElevatedButton(
                      onPressed: () => vm.fetchExhibitions(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        padding: EdgeInsets.symmetric(
                          horizontal: 32.w,
                          vertical: 14.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Try Again',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
                : state.exhibitions.isEmpty
                ? Center(
              child: Padding(
                padding: EdgeInsets.all(32.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.event_busy_rounded,
                      size: 80,
                      color: AppColors.textLight.withOpacity(0.5),
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'No Data Available',
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'Currently there are no exhibitions to display.\nCheck back later!',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.textLight,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24.h),
                    OutlinedButton(
                      onPressed: () => vm.fetchExhibitions(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: AppColors.secondary,
                          width: 2,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 32.w,
                          vertical: 14.h,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Refresh',
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
                : RefreshIndicator(
              color: AppColors.secondary,
              onRefresh: () => vm.fetchExhibitions(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.only(top: 16.h, bottom: 100.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Banner Slider
                    if (vm.upcomingEvents.isNotEmpty)
                      EventBannerSlider(
                        upcomingEvents: vm.upcomingEvents,
                      ),

                    SizedBox(height: 8.h),

                    /// Quick Stats Cards
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        children: [
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.event_available_rounded,
                              label: 'Ongoing',
                              count: vm.ongoingEvents.length,
                              color: AppColors.secondary,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.upcoming_rounded,
                              label: 'Upcoming',
                              count: vm.upcomingEvents.length,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _buildStatCard(
                              icon: Icons.history_rounded,
                              label: 'Previous',
                              count: vm.previousEvents.length,
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// Ongoing Events Section
                    if (vm.ongoingEvents.isNotEmpty)
                      ExhibitionSection(
                        title: "Ongoing Events",
                        events: vm.ongoingEvents.take(5).toList(),
                        onViewAll: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AllEventsScreen(
                                title: "Ongoing Events",
                                events: vm.ongoingEvents,
                              ),
                            ),
                          );
                        },
                      ),

                    /// Upcoming Events Section
                    if (vm.upcomingEvents.isNotEmpty)
                      ExhibitionSection(
                        title: "Upcoming Events",
                        events: vm.upcomingEvents.take(5).toList(),
                        onViewAll: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AllEventsScreen(
                                title: "Upcoming Events",
                                events: vm.upcomingEvents,
                              ),
                            ),
                          );
                        },
                      ),

                    /// Previous Events Section
                    if (vm.previousEvents.isNotEmpty)
                      ExhibitionSection(
                        title: "Previous Events",
                        events: vm.previousEvents.take(5).toList(),
                        onViewAll: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AllEventsScreen(
                                title: "Previous Events",
                                events: vm.previousEvents,
                              ),
                            ),
                          );
                        },
                      ),

                    /// Empty State if no events in any category
                    if (vm.ongoingEvents.isEmpty &&
                        vm.upcomingEvents.isEmpty &&
                        vm.previousEvents.isEmpty)
                      Container(
                        padding: EdgeInsets.all(40.w),
                        child: Column(
                          children: [
                            Icon(
                              Icons.event_note_rounded,
                              size: 80,
                              color: AppColors.textLight.withOpacity(0.5),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'No Events Available',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textDark,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'There are no exhibitions to display at the moment',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.textLight,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),

      /// Modern Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  icon: Icons.explore_rounded,
                  label: 'Explore',
                  isSelected: _selectedIndex == 0,
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                _buildNavItem(
                  icon: Icons.calendar_today_rounded,
                  label: 'Events',
                  isSelected: _selectedIndex == 1,
                  onTap: () => setState(() => _selectedIndex = 1),
                ),
                _buildNavItem(
                  icon: Icons.location_on_rounded,
                  label: 'Location',
                  isSelected: _selectedIndex == 2,
                  onTap: () => setState(() => _selectedIndex = 2),
                ),
                _buildNavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  isSelected: _selectedIndex == 3,
                  onTap: () => setState(() => _selectedIndex = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget
  _buildStatCard({
    required IconData icon,
    required String label,
    required int count,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(height: 8.h),
          Text(
            count.toString(),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textLight,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16.w : 12.w,
          vertical: 8.h,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.secondary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.secondary : AppColors.textLight,
              size: 24,
            ),
            if (isSelected) ...[
              SizedBox(width: 8.w),
              Text(
                label,
                style: TextStyle(
                  color: AppColors.secondary,
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/widgets/exhibition_banner.dart';
// import '../../../core/widgets/exhibition_section.dart';
// import '../viewmodel/exhibition_viewmodel.dart';
// import 'all_events_screen.dart';
//
// class ExploreScreen extends ConsumerStatefulWidget {
//   const ExploreScreen({super.key});
//
//   @override
//   ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
// }
//
// class _ExploreScreenState extends ConsumerState<ExploreScreen> {
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() => ref.read(exhibitionProvider.notifier).fetchExhibitions());
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(exhibitionProvider);
//     final vm = ref.read(exhibitionProvider.notifier);
//
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(80.h), // ✅ increased height
//         child: AppBar(
//           backgroundColor: Colors.blueAccent,
//           elevation: 0,
//           leading: const Icon(Icons.menu, color: Colors.white),
//           title: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: const [
//               Text(
//                 "Current Location",
//                 style: TextStyle(color: Colors.white70, fontSize: 12),
//               ),
//               Text(
//                 "New York, U.S.A",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18, // ✅ slightly bigger
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//           centerTitle: true,
//           actions: [
//             IconButton(
//               onPressed: () {
//                 // TODO: navigate to notifications page
//               },
//               icon: const Icon(Icons.notifications_none, color: Colors.white),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(right: 16.0),
//               child: CircleAvatar(
//                 radius: 18, // ✅ slightly bigger
//                 backgroundColor: Colors.white,
//                 child: const Icon(Icons.person, color: Colors.blueAccent),
//               ),
//             ),
//           ],
//         ),
//       ),
//
//       body: state.isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : state.error != null
//           ? Center(child: Text(state.error!))
//           : RefreshIndicator(
//         onRefresh: () => vm.fetchExhibitions(),
//         child: SingleChildScrollView(
//           physics: const AlwaysScrollableScrollPhysics(),
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               EventBannerSlider(upcomingEvents: vm.upcomingEvents),
//
//               // ✅ Limited 2 per section + View All button
//               ExhibitionSection(
//                 title: "Ongoing Events",
//                 events: vm.ongoingEvents.take(5).toList(),
//
//                 onViewAll: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => AllEventsScreen(
//                         title: "Ongoing Events",
//                         events: vm.ongoingEvents,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               SizedBox(height: 16.h),
//               ExhibitionSection(
//                 title: "Upcoming Events",
//                 events: vm.upcomingEvents.take(5).toList(),
//                 onViewAll: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => AllEventsScreen(
//                         title: "Upcoming Events",
//                         events: vm.upcomingEvents,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               SizedBox(height: 16.h),
//               ExhibitionSection(
//                 title: "Previous Events",
//                 events: vm.previousEvents.take(5).toList(),
//                 onViewAll: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => AllEventsScreen(
//                         title: "Previous Events",
//                         events: vm.previousEvents,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: 0,
//         selectedItemColor: Colors.blueAccent,
//         unselectedItemColor: Colors.grey,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explore'),
//           BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Events'),
//           BottomNavigationBarItem(icon: Icon(Icons.location_on), label: 'Location'),
//           BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
//         ],
//       ),
//     );
//   }
// }
