// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'app_colors.dart';
//
// class AppTextStyles {
//   static final headline = TextStyle(
//     fontSize: 22.sp,
//     fontWeight: FontWeight.bold,
//     color: AppColors.textDark,
//   );
//
//   static final subtitle = TextStyle(
//     fontSize: 14.sp,
//     fontWeight: FontWeight.w400,
//     color: AppColors.textLight,
//   );
//
//   static final button = TextStyle(
//     fontSize: 16.sp,
//     fontWeight: FontWeight.w600,
//     color: Colors.white,
//   );
// }



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class AppTextStyles {
  static final headline = TextStyle(
    fontSize: 26.sp,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
    letterSpacing: 0.5,
  );

  static final subtitle = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textLight,
    height: 1.5,
  );

  static final button = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static final footer = TextStyle(
    fontSize: 12.sp,
    color: AppColors.textLight,
    height: 1.4,
  );
}


