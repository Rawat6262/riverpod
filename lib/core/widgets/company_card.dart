// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
// import '../../../../core/network/image_builder.dart';
//
// class CompanyCard extends StatelessWidget {
//   final Company company;
//   const CompanyCard({super.key, required this.company});
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 160,
//       margin: const EdgeInsets.only(right: 12),
//       child: Card(
//         elevation: 3,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
//               child:
//               ApiImage(
//                 imageUrl: company.CompanyUrl ?? '',
//                 fit: BoxFit.cover,
//               ),
//             ),
//             // ClipRRect(
//             //   borderRadius:
//             //   const BorderRadius.vertical(top: Radius.circular(12)),
//             //   child: ApiImage(
//             //     filename: company.filename,
//             //     pathname: company.path,
//             //     width: double.infinity,
//             //     height: 100,
//             //     fit: BoxFit.cover,
//             //   ),
//             // ),
//             Padding(
//               padding: const EdgeInsets.all(4.0),
//               child: Text(
//                 company.name,
//                 maxLines: 1,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(fontWeight: FontWeight.w600),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


// ===============================================
// FILE 3: company_card.dart (Updated for consistency)
// ===============================================

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
import '../../../core/network/image_builder.dart';
import '../../../core/theme/app_colors.dart';

class CompanyCard extends StatelessWidget {
  final Company company;

  const CompanyCard({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    final imageUrl = company.companyUrl != null && company.companyUrl!.isNotEmpty
        ? company.companyUrl!
        : "${company.path}/${company.filename}";

    return Container(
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
                      fontWeight: FontWeight.w700,
                      fontSize: 14.sp,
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
    );
  }
}