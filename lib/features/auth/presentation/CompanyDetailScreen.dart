// ===============================================
// FILE 2: company_detail_screen.dart (UPDATED)
// ===============================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';
import 'package:riverpod_sm_practise/core/widgets/company_side_menu.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_list_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/company_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';

class CompanyDetailScreen extends ConsumerWidget {
  final String companyId;

  const CompanyDetailScreen({super.key, required this.companyId});

  Future<void> _launchUrl(String url) async {
    if (url.isEmpty) return;

    // Add https:// if not present
    String finalUrl = url;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      finalUrl = 'https://$url';
    }

    final Uri uri = Uri.parse(finalUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    if (phoneNumber.isEmpty) return;
    final Uri uri = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _sendEmail(String email) async {
    if (email.isEmpty) return;
    final Uri uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final companyState = ref.watch(companyDetailProvider(companyId));

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: companyState.maybeWhen(
        data: (company) => CompanySideMenu(
          company: company,
          onLaunchUrl: _launchUrl,
          onPhoneCall: _makePhoneCall,
          onEmail: _sendEmail,
        ),
        orElse: () => null,
      ),
      body: companyState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _errorState(e),
        data: (company) {
          final imageUrl = company.companyUrl ?? company.companyImageUrl ?? "${company.path}/${company.filename}";

          return CustomScrollView(
            slivers: [
              // ================= HERO =================
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                backgroundColor: AppColors.primary,
                title: const Text("Company Details"),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      ApiImage(
                        imageUrl: imageUrl,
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
                            Row(
                              children: [
                                _statusChip(company.nature),
                                if (company.stallNo != null && company.stallNo!.isNotEmpty) ...[
                                  const SizedBox(width: 8),
                                  _stallChip(company.stallNo!, company.hallNo ?? ""),
                                ],
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              company.name,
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
                      // Contact Cards
                      _actionCard(
                        icon: Icons.email,
                        title: "Email",
                        value: company.email,
                        onTap: () => _sendEmail(company.email),
                      ),
                      _actionCard(
                        icon: Icons.phone,
                        title: "Phone",
                        value: company.phoneNumber,
                        onTap: () => _makePhoneCall(company.phoneNumber),
                      ),

                      if (company.website.isNotEmpty)
                        _actionCard(
                          icon: Icons.language,
                          title: "Website",
                          value: company.website,
                          onTap: () => _launchUrl(company.website),
                        ),

                      _infoCard(
                        icon: Icons.location_on,
                        title: "Address",
                        value: "${company.address}${company.pincode.isNotEmpty ? '\nPincode: ${company.pincode}' : ''}",
                      ),

                      _infoCard(
                        icon: Icons.business,
                        title: "Nature",
                        value: company.nature,
                      ),

                      if (company.stallNo != null && company.stallNo!.isNotEmpty)
                        _infoCard(
                          icon: Icons.store,
                          title: "Stall Information",
                          value: "Stall No: ${company.stallNo}\nHall No: ${company.hallNo ?? 'N/A'}",
                        ),

                      if (company.about.isNotEmpty) ...[
                        _section("About Company"),
                        _paragraph(company.about),
                      ],

                      // ================= PRODUCTS SECTION =================
                      _productsSection(context, ref),

                      const SizedBox(height: 40),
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

  // ================= PRODUCTS SECTION =================

  Widget _productsSection(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productListProvider(companyId));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Products",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductListScreen(companyId: companyId),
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
        ),
        productsState.when(
          data: (products) {
            if (products.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  "No products available.",
                  style: TextStyle(color: AppColors.textLight),
                ),
              );
            }
            return SizedBox(
              height: 240,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: products.length > 6 ? 6 : products.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return _productCard(product);
                },
              ),
            );
          },
          loading: () => const Padding(
            padding: EdgeInsets.all(20),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (err, stack) => Text(
            "Error loading products: $err",
            style: const TextStyle(color: AppColors.secondary),
          ),
        ),
      ],
    );
  }

  Widget _productCard(dynamic product) {
    return Container(
      width: 160,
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
              imageUrl: product.productUrl ?? '',
              height: 140,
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
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: AppColors.textDark,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "₹${product.price.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.secondary,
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

  // ================= HELPERS =================

  Widget _statusChip(String nature) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        nature.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _stallChip(String stallNo, String hallNo) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        hallNo.isNotEmpty ? "$hallNo - $stallNo" : stallNo,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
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
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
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
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textLight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textLight),
          ],
        ),
      ),
    );
  }

  Widget _errorState(Object err) {
    return Center(child: Text("Error: $err"));
  }
}


// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/network/image_builder.dart';
// import 'package:riverpod_sm_practise/core/widgets/company_side_menu.dart';
// import 'package:riverpod_sm_practise/features/auth/presentation/product_list_screen.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/company_viewmodel.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';
//
// class CompanyDetailScreen extends ConsumerWidget {
//   final String companyId;
//
//   const CompanyDetailScreen({super.key, required this.companyId});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final companyState = ref.watch(companyDetailProvider(companyId));
//     final productsState = ref.watch(productListProvider(companyId));
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Company Details'),
//         backgroundColor: Colors.blueAccent,
//       ),
//       drawer: CompanySideMenu(),
//       body: companyState.when(
//         data: (company) => SingleChildScrollView(
//           padding: EdgeInsets.all(16.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // --- Company Info ---
//             //  if (company.path.isNotEmpty)
//
//                 ClipRRect(
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
//                   child:
//                   ApiImage(
//                     imageUrl: company.CompanyUrl ?? "",
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 // Center(
//                 //   child: ClipRRect(
//                 //     borderRadius: BorderRadius.circular(12.r),
//                 //     child: ApiImage(
//                 //       filename: company.filename,
//                 //       pathname: company.path,
//                 //       width: double.infinity,
//                 //       height: 200.h,
//                 //       fit: BoxFit.cover,
//                 //     ),
//                 //   ),
//                 // ),
//               SizedBox(height: 20.h),
//               Text(
//                 company.name,
//                 style: TextStyle(
//                   fontSize: 20.sp,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.indigo,
//                 ),
//               ),
//               SizedBox(height: 8.h),
//               Text("📧 ${company.email}", style: TextStyle(fontSize: 14.sp)),
//               Text("🏭 Nature: ${company.nature}",
//                   style: TextStyle(fontSize: 14.sp)),
//               Text("📍 Address: ${company.address}",
//                   style: TextStyle(fontSize: 14.sp)),
//               if (company.about.isNotEmpty) ...[
//                 SizedBox(height: 16.h),
//                 Text(
//                   "About Company",
//                   style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 8.h),
//                 Text(
//                   company.about,
//                   style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
//                 ),
//               ],
//               SizedBox(height: 24.h),
//
//               // --- Products Section ---
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Products",
//                     style: TextStyle(
//                       fontSize: 18.sp,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               ProductListScreen(companyId: companyId),
//                         ),
//                       );
//                     },
//                     child: const Text("View All →"),
//                   ),
//                 ],
//               ),
//
//               productsState.when(
//                 data: (products) {
//                   if (products.isEmpty) {
//                     return const Text("No products available.");
//                   }
//                   return SizedBox(
//                     height: 220.h,
//                     child: ListView.separated(
//                       scrollDirection: Axis.horizontal,
//                       itemCount:
//                       products.length > 5 ? 5 : products.length, // show few
//                       separatorBuilder: (_, __) => SizedBox(width: 12.w),
//                       itemBuilder: (context, index) {
//                         final p = products[index];
//                         return Container(
//                           width: 160.w,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: Colors.white,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black12,
//                                 blurRadius: 6,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               // AspectRatio(
//                               //   aspectRatio: 4 / 3,
//                               //   child: ApiImage(
//                               //     imageUrl: p.productUrl ?? '',
//                               //     fit: BoxFit.cover,
//                               //   ),
//                               // ),
//                               // ClipRRect(
//                               //   borderRadius: BorderRadius.vertical(
//                               //     top: Radius.circular(12.r),
//                               //   ),
//                               //   child: ApiImage(
//                               //     filename: p.filename,
//                               //     pathname: p.path,
//                               //     width: double.infinity,
//                               //     height: 120.h,
//                               //     fit: BoxFit.cover,
//                               //   ),
//                               // ),
//
//                               ClipRRect(
//                                 borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
//                                 child:
//                                 ApiImage(
//                                   imageUrl: p.productUrl ?? '',
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                               Padding(
//                                 padding: EdgeInsets.all(8.w),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       p.name,
//                                       style: TextStyle(
//                                           fontWeight: FontWeight.bold,
//                                           fontSize: 14.sp),
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                     Text(
//                                       "₹${p.price.toStringAsFixed(0)}",
//                                       style: TextStyle(
//                                         color: Colors.green[700],
//                                         fontSize: 13.sp,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   );
//                 },
//                 loading: () => const Center(
//                     child: Padding(
//                         padding: EdgeInsets.all(8.0),
//                         child: CircularProgressIndicator())),
//                 error: (err, stack) =>
//                     Text("Error loading products: $err"),
//               ),
//             ],
//           ),
//         ),
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (err, stack) => Center(child: Text("Error: $err")),
//       ),
//     );
//   }
// }
