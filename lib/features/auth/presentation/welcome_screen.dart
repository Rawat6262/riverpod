// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import '../../../core/theme/app_colors.dart';
// import '../../../core/theme/app_text_styles.dart';
// import '../../../core/widgets/primary_button.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// class WelcomeScreen extends ConsumerWidget {
//   const WelcomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Icon(Icons.arrow_back_ios, size: 20),
//               ),
//               const Spacer(),
//
//               /// Illustration
//               SizedBox(
//                 height: 220.h,
//                 child: Image.asset(
//                   "assets/images/welcome.jpg",
//                   fit: BoxFit.contain,
//                 ),
//               ),
//               24.verticalSpace,
//
//               /// Title
//               Text(
//                 "Create your Coinpay account",
//                 style: AppTextStyles.headline.copyWith(fontSize: 22.sp),
//                 textAlign: TextAlign.center,
//               ),
//               12.verticalSpace,
//
//               /// Subtitle
//               Text(
//                 "Coinpay is a powerful wallet that allows you to easily "
//                     "send, receive, and track all your transactions.",
//                 style: AppTextStyles.subtitle.copyWith(fontSize: 14.sp),
//                 textAlign: TextAlign.center,
//               ),
//               const Spacer(),
//
//               /// Buttons
//               PrimaryButton(
//                 text: "Sign up",
//             onPressed: () => context.push('/signup'),
//
//             //    onPressed: () => context.pushNamed('signup'),
//               ),
//               12.verticalSpace,
//               PrimaryButton(
//                 text: "Log in",
//                 onPressed: () => context.push('/login'),
//                // onPressed: () => context.pushNamed('login'),
//
//               ),
//               16.verticalSpace,
//
//               /// Footer text
//               Text.rich(
//                 TextSpan(
//                   text: "By continuing you accept our ",
//                   style: AppTextStyles.subtitle.copyWith(fontSize: 12.sp),
//                   children: [
//                     TextSpan(
//                       text: "Terms of Service ",
//                       style: TextStyle(
//                         color: AppColors.primary,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     const TextSpan(text: "and "),
//                     TextSpan(
//                       text: "Privacy Policy",
//                       style: TextStyle(
//                         color: AppColors.primary,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ],
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               20.verticalSpace,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/primary_button.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Back icon
              // Align(
              //   alignment: Alignment.centerLeft,
              //   child: Container(
              //     decoration: BoxDecoration(
              //       color: Colors.white,
              //       shape: BoxShape.circle,
              //       boxShadow: const [
              //         BoxShadow(
              //           color: Colors.black12,
              //           blurRadius: 4,
              //           offset: Offset(0, 2),
              //         ),
              //       ],
              //     ),
              //     padding: const EdgeInsets.all(8),
              //     child: Icon(
              //       Icons.arrow_back_ios,
              //       size: 22,
              //       color: AppColors.primary,
              //     ),
              //   ),
              // ),

              const Spacer(),

              /// Illustration Card
              Container(
                height: 220.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 6),
                    ),
                  ],
                  image: const DecorationImage(
                    image: AssetImage("assets/images/Welcome.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 24.h),

              /// Gradient Title Card
              Container(
                width: double.infinity,
                constraints: BoxConstraints(minHeight: 80.h),
                padding:
                EdgeInsets.symmetric(horizontal: 20.w, vertical: 14.h),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      AppColors.primary,
                      AppColors.secondary,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Text(
                  "Create your Onexhib account",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headline.copyWith(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    shadows: const [
                      Shadow(
                        color: Colors.black26,
                        offset: Offset(0, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              /// Subtitle
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  "Your gateway to every exhibition experience",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.subtitle.copyWith(
                    color: AppColors.textDark.withOpacity(0.85),
                    height: 1.8,
                    fontSize: 14,
                    shadows: const [
                      Shadow(
                        color: Colors.black12,
                        offset: Offset(0, 1),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(),

              /// Sign Up Button
              PrimaryButton(
                text: "Sign up",
                onPressed: () => context.push('/signup'),
              ),

              SizedBox(height: 12.h),

              /// Login Button
              PrimaryButton(
                text: "Log in",
                isOutlined: true,
                onPressed: () => context.push('/login'),
              ),

              SizedBox(height: 16.h),

              /// Footer
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: "By continuing you accept our ",
                    style: AppTextStyles.footer.copyWith(fontSize: 12),
                    children: [
                      TextSpan(
                        text: "Terms of Service ",
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          fontSize: 12,
                        ),
                      ),
                      const TextSpan(text: "and "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}




