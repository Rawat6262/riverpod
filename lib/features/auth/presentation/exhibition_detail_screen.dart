// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:riverpod_sm_practise/core/network/image_builder.dart';
// import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
// import 'package:riverpod_sm_practise/core/widgets/exhibiton_side_menu.dart';
// import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/company_list_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_detail_viewmodel.dart';
//
// class ExhibitionDetailScreen extends ConsumerWidget {
//   final String exhibitionId;
//   final Exhibition event;
//
//   const ExhibitionDetailScreen({
//     super.key,
//     required this.exhibitionId,
//     required this.event,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final detailState = ref.watch(exhibitionDetailProvider(exhibitionId));
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         title: const Text("Exhibition Details"),
//         backgroundColor: AppColors.primary,
//         elevation: 0,
//       ),
//       drawer: ExhibitionSideMenu(
//         layoutUrl: event.layoutUrl ?? "",
//       ),
//       body: detailState.when(
//         data: (exhibition) {
//           return SingleChildScrollView(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//
//                 /// 🔹 Exhibition Banner
//                 AspectRatio(
//                   aspectRatio: 4 / 3,
//                   child: ApiImage(
//                     imageUrl: event.exhibitionUrl ?? "",
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//
//                 /// 🔹 Main Content Card
//                 Container(
//                   transform: Matrix4.translationValues(0, -20, 0),
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(24),
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withOpacity(0.08),
//                         blurRadius: 12,
//                         offset: const Offset(0, -4),
//                       )
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       /// 🔹 Title
//                       Text(
//                         exhibition.exhibitionName,
//                         style: const TextStyle(
//                           fontSize: 24,
//                           fontWeight: FontWeight.bold,
//                           color: AppColors.textDark,
//                         ),
//                       ),
//
//                       const SizedBox(height: 12),
//
//                       /// 🔹 Info Bullets
//                       _infoRow(
//                         Icons.calendar_today,
//                         "${DateFormat.yMMMd().format(exhibition.startingDate)}"
//                             " - ${DateFormat.yMMMd().format(exhibition.endingDate)}",
//                       ),
//
//                       const SizedBox(height: 6),
//
//                       _infoRow(
//                         Icons.location_on,
//                         "${exhibition.venue}, ${exhibition.exhibitionAddress}",
//                       ),
//
//                       const SizedBox(height: 20),
//
//                       /// 🔹 About Section
//                       _sectionTitle("About Exhibition"),
//                       const SizedBox(height: 8),
//                       Text(
//                         exhibition.aboutExhibition,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           height: 1.6,
//                           color: AppColors.textLight,
//                         ),
//                       ),
//
//                       const SizedBox(height: 24),
//
//                       /// 🔹 Companies Section
//                     //  _sectionTitle("Participating Companies"),
//                       const SizedBox(height: 12),
//                       CompanyListSection(exhibitionId: exhibition.id),
//
//                       const SizedBox(height: 32),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (err, _) => _errorState(err),
//       ),
//     );
//   }
//
//   /// 🔹 Reusable Info Row (Icon + Text)
//   Widget _infoRow(IconData icon, String text) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(icon, size: 18, color: AppColors.secondary),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Text(
//             text,
//             style: const TextStyle(
//               fontSize: 14,
//               color: AppColors.textDark,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   /// 🔹 Section Title
//   Widget _sectionTitle(String title) {
//     return Text(
//       title,
//       style: const TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.w600,
//         color: AppColors.primary,
//       ),
//     );
//   }
//
//   /// 🔹 Error UI
//   Widget _errorState(Object err) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error_outline, size: 64, color: Colors.red),
//             const SizedBox(height: 16),
//             const Text(
//               "Something went wrong",
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               "$err",
//               textAlign: TextAlign.center,
//               style: const TextStyle(color: Colors.red),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/exhibiton_side_menu.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/company_list_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_detail_viewmodel.dart';

class ExhibitionDetailScreen extends ConsumerWidget {
  final String exhibitionId;
  final Exhibition event;

  const ExhibitionDetailScreen({
    super.key,
    required this.exhibitionId,
    required this.event,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(exhibitionDetailProvider(exhibitionId));

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: state.maybeWhen(
        data: (exhibition) =>
            ExhibitionSideMenu(exhibition: exhibition),
        orElse: () => null,
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _errorState(e),
        data: (exhibition) {
          return CustomScrollView(
            slivers: [

              // ================= HERO =================
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                backgroundColor: AppColors.primary,
                title: const Text("Exhibition Details"),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      ApiImage(
                        imageUrl: exhibition.exhibitionUrl ?? "",
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.3),
                              Colors.black.withOpacity(0.7),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        left: 16,
                        right: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _statusChip(exhibition),
                            const SizedBox(height: 8),
                            Text(
                              exhibition.exhibitionName,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ================= CONTENT =================
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      _infoCard(
                        icon: Icons.calendar_today,
                        title: "Dates",
                        value:
                        "${DateFormat.yMMMd().format(exhibition.startingDate)} - "
                            "${DateFormat.yMMMd().format(exhibition.endingDate)}",
                      ),

                      _infoCard(
                        icon: Icons.location_on,
                        title: "Venue",
                        value:
                        "${exhibition.venue}\n${exhibition.exhibitionAddress}",
                      ),

                      _section("About Exhibition"),
                      _paragraph(exhibition.aboutExhibition),

                      // ================= COMPANY LIST (RESTORED) =================
                      _section("Participating Companies"),
                      CompanyListSection(exhibitionId: exhibition.id),

                      // if (exhibition.speakers != null) ...[
                      //   _section("Speakers"),
                      //   _paragraph(exhibition.speakers!),
                      // ],
                      //
                      // if (exhibition.session != null) ...[
                      //   _section("Sessions"),
                      //   _paragraph(exhibition.session!),
                      // ],
                      //
                      // if (exhibition.sponsor != null) ...[
                      //   _section("Sponsor"),
                      //   _paragraph(exhibition.sponsor!),
                      // ],

                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ================= HELPERS =================

  Widget _statusChip(Exhibition exhibition) {
    final now = DateTime.now();
    final status =
    now.isBefore(exhibition.startingDate)
        ? "UPCOMING"
        : now.isAfter(exhibition.endingDate)
        ? "ENDED"
        : "LIVE";

    final color = status == "LIVE"
        ? AppColors.secondary
        : status == "UPCOMING"
        ? AppColors.accent
        : AppColors.textLight;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _section(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _paragraph(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        height: 1.6,
        color: AppColors.textDark,
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textLight)),
                const SizedBox(height: 4),
                Text(value,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorState(Object err) {
    return Center(child: Text("Error: $err"));
  }
}
