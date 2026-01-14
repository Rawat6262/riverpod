// ===============================================
// FILE 1: company_list_section.dart
// ===============================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
import '../viewmodel/company_viewmodel.dart';
import 'all_companies_screen.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/network/image_builder.dart';

class CompanyListSection extends ConsumerWidget {
  final String exhibitionId;

  const CompanyListSection({super.key, required this.exhibitionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companiesState = ref.watch(companyListProvider(exhibitionId));

    return companiesState.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        ),
      ),
      error: (e, _) => Text(
        "Error: $e",
        style: const TextStyle(color: AppColors.secondary),
      ),
      data: (companies) {
        if (companies.isEmpty) return const SizedBox.shrink();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(context),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: companies.length > 6 ? 6 : companies.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (_, index) {
                  final Company company = companies[index];
                  return _companyCard(company);
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "Companies",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AllCompaniesScreen(exhibitionId: exhibitionId),
                ),
              );
            },
            child: const Text(
              "View All",
              style: TextStyle(
                fontSize: 14,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _companyCard(Company company) {
    final imageUrl = company.companyUrl != null && company.companyUrl!.isNotEmpty
        ? company.companyUrl!
        : "${company.path}/${company.filename}";

    return Container(
      width: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: ApiImage(
              imageUrl: imageUrl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    company.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: AppColors.textDark,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    company.nature,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textLight,
                    ),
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



// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
// import '../viewmodel/company_viewmodel.dart';
// import 'all_companies_screen.dart';
// import '../../../core/theme/app_colors.dart';
// import '../../../core/network/image_builder.dart';
//
// class CompanyListSection extends ConsumerWidget {
//   final String exhibitionId;
//
//   const CompanyListSection({super.key, required this.exhibitionId});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final companiesState = ref.watch(companyListProvider(exhibitionId));
//
//     return companiesState.when(
//       loading: () => const Padding(
//         padding: EdgeInsets.all(20),
//         child: Center(child: CircularProgressIndicator()),
//       ),
//       error: (e, _) => Text("Error: $e"),
//       data: (companies) {
//         if (companies.isEmpty) return const SizedBox.shrink();
//
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _header(context),
//
//             SizedBox(
//               height: 240,
//               child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                 itemCount: companies.length > 6 ? 6 : companies.length,
//                 separatorBuilder: (_, __) => const SizedBox(width: 16),
//                 itemBuilder: (_, index) {
//                   final Company company = companies[index];
//                   return _companyCard(company);
//                 },
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   // ================= HEADER =================
//
//   Widget _header(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//
//           TextButton(
//             child: const Text("View All"),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) =>
//                       AllCompaniesScreen(exhibitionId: exhibitionId),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ================= CARD =================
//
//   Widget _companyCard(Company company) {
//     final imageUrl = company.CompanyUrl != null &&
//         company.CompanyUrl!.isNotEmpty
//         ? company.CompanyUrl!
//         : "${company.path}/${company.filename}";
//
//     return Container(
//       width: 190,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(18),
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//             blurRadius: 12,
//             color: Colors.black.withOpacity(0.08),
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // IMAGE
//           ClipRRect(
//             borderRadius:
//             const BorderRadius.vertical(top: Radius.circular(18)),
//             child: ApiImage(
//               imageUrl: imageUrl,
//               height: 120,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   company.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 14,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   company.nature,
//                   maxLines: 1,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     color: AppColors.textLight,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   company.address,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 11,
//                     color: AppColors.textLight,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

