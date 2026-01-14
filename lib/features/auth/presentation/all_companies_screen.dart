// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/core/widgets/company_card.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/CompanyDetailScreen.dart';
// import '../viewmodel/company_viewmodel.dart';
//
// class AllCompaniesScreen extends ConsumerWidget {
//   final String exhibitionId;
//
//   const AllCompaniesScreen({super.key, required this.exhibitionId});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final companiesState = ref.watch(companyListProvider(exhibitionId));
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('All Companies'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: companiesState.when(
//         data: (companies) {
//           if (companies.isEmpty) {
//             return const Center(child: Text("No companies found"));
//           }
//           return GridView.builder(
//             padding: const EdgeInsets.all(16),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2, // ✅ like event cards
//               mainAxisSpacing: 16,
//               crossAxisSpacing: 16,
//               childAspectRatio: 0.75,
//             ),
//             itemCount: companies.length,
//
//             itemBuilder: (context, index) {
//               final company = companies[index];
//               return GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => CompanyDetailScreen(companyId: company.id),
//                     ),
//                   );
//                 },
//                 child: CompanyCard(company: company),
//               );
//             },
//
//             // itemBuilder: (context, index) {
//             //   final company = companies[index];
//             //   return CompanyCard(company: company);
//             // },
//           );
//         },
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (err, stack) => Center(child: Text('Error: $err')),
//       ),
//     );
//   }
// }



// ===============================================
// FILE 2: all_companies_screen.dart
// ===============================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/CompanyDetailScreen.dart';
import '../viewmodel/company_viewmodel.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/network/image_builder.dart';
import '../model/company_modeel.dart';

class AllCompaniesScreen extends ConsumerStatefulWidget {
  final String exhibitionId;

  const AllCompaniesScreen({super.key, required this.exhibitionId});

  @override
  ConsumerState<AllCompaniesScreen> createState() => _AllCompaniesScreenState();
}

class _AllCompaniesScreenState extends ConsumerState<AllCompaniesScreen> {
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    final companiesState = ref.watch(companyListProvider(widget.exhibitionId));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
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
          'All Companies',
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
      body: companiesState.when(
        data: (companies) {
          if (companies.isEmpty) {
            return const Center(
              child: Text(
                "No companies found",
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textLight,
                ),
              ),
            );
          }
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: _isGridView ? _buildGridView(companies) : _buildListView(companies),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        ),
        error: (err, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: AppColors.secondary,
              ),
              const SizedBox(height: 16),
              Text(
                'Error: $err',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= GRID VIEW =================

  Widget _buildGridView(List<Company> companies) {
    return GridView.builder(
      itemCount: companies.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.70,
      ),
      itemBuilder: (_, index) {
        final company = companies[index];
        return _buildGridCard(company);
      },
    );
  }

  Widget _buildGridCard(Company company) {
    final imageUrl = company.companyUrl != null && company.companyUrl!.isNotEmpty
        ? company.companyUrl!
        : "${company.path}/${company.filename}";

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CompanyDetailScreen(companyId: company.id),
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
              child: ApiImage(
                imageUrl: imageUrl,
                height: 140.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      company.nature,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.textLight,
                      ),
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

  Widget _buildListView(List<Company> companies) {
    return ListView.builder(
      itemCount: companies.length,
      itemBuilder: (_, index) {
        final company = companies[index];
        final imageUrl = company.companyUrl != null && company.companyUrl!.isNotEmpty
            ? company.companyUrl!
            : "${company.path}/${company.filename}";

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CompanyDetailScreen(companyId: company.id),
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
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
                  child: ApiImage(
                    imageUrl: imageUrl,
                    width: 120.w,
                    height: double.infinity,
                    fit: BoxFit.cover,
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
                          company.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textDark,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              company.nature,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.sp,
                                color: AppColors.textLight,
                              ),
                            ),
                            if (company.address.isNotEmpty)
                              Text(
                                company.address,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  color: AppColors.textLight,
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
      },
    );
  }
}




