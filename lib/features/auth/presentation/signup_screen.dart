// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';
// import 'package:riverpod_sm_practise/core/widgets/app_text_field.dart';
// import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
// import '../viewmodel/signup_viewmodel.dart';
//
// class SignUpScreen extends ConsumerWidget {
//   const SignUpScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(signUpViewModelProvider);
//     final viewModel = ref.read(signUpViewModelProvider.notifier);
//
//     // ✅ Show error message if exists
//     if (state.errorMessage != null) {
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(state.errorMessage!),
//             backgroundColor: Colors.red,
//             duration: const Duration(seconds: 2),
//           ),
//         );
//         viewModel.clearError();
//       });
//     }
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF5F5F5),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black54, size: 20),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.all(24.w),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: Image.asset(
//                   'assets/images/applogo.png',
//                   height: 80.h,
//                 ),
//               ),
//               30.verticalSpace,
//
//               Text(
//                 'Sign Up',
//                 style: TextStyle(
//                   fontSize: 28.sp,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black87,
//                 ),
//               ),
//               30.verticalSpace,
//
//
//               AppTextField(
//                 controller: viewModel.nameController,
//                 label: "Name",
//                 hint: "Enter your full name",
//                 icon: Icons.person_outline,
//                 errorText: state.nameError, // 👈 added
//               ),
//               AppTextField(
//                 controller: viewModel.phoneController,
//                 label: "Phone Number",
//                 hint: "Enter your phone number",
//                 icon: Icons.phone_outlined,
//                 errorText: state.phoneError, backgroundColor: null, borderRadius: null, contentPadding: null, // 👈 added
//               ),
//               AppTextField(
//                 controller: viewModel.emailController,
//                 label: "Email",
//                 hint: "name@example.com",
//                 icon: Icons.email_outlined,
//                 errorText: state.emailError, backgroundColor: null, borderRadius: null, contentPadding: null, // 👈 added
//               ),
//               AppTextField(
//                 controller: viewModel.passwordController,
//                 label: "Password",
//                 hint: "Enter your password",
//                 isPassword: true,
//                 isPasswordVisible: state.isPasswordVisible,
//                 onTogglePassword: viewModel.togglePasswordVisibility,
//                 icon: Icons.lock_outline,
//                 errorText: state.passwordError, backgroundColor: "", borderRadius: "", contentPadding: "", // 👈 added
//               ),
//
//               // ✅ Use controllers from ViewModel (not creating new ones!)
//               // AppTextField(
//               //   controller: viewModel.nameController,
//               //   label: "Name",
//               //   hint: "Enter your full name",
//               //   icon: Icons.person_outline,
//               // ),
//               // AppTextField(
//               //   controller: viewModel.phoneController,
//               //   label: "Phone Number",
//               //   hint: "Enter your phone number",
//               //   keyboardType: TextInputType.phone,
//               //   icon: Icons.phone_outlined,
//               // ),
//               // AppTextField(
//               //   controller: viewModel.emailController,
//               //   label: "Email",
//               //   hint: "name@example.com",
//               //   keyboardType: TextInputType.emailAddress,
//               //   icon: Icons.email_outlined,
//               //   onChanged: (value) => viewModel.validateEmail(value),
//               // ),
//               // AppTextField(
//               //   controller: viewModel.passwordController,
//               //   label: "Password",
//               //   hint: "Enter your password",
//               //   isPassword: true,
//               //   isPasswordVisible: state.isPasswordVisible,
//               //   onTogglePassword: viewModel.togglePasswordVisibility,
//               //   icon: Icons.lock_outline,
//               // ),
//               30.verticalSpace,
//
//               PrimaryButton(
//                 text: state.isLoading ? "Signing Up..." : "Continue",
//
//                 onPressed: state.isLoading
//                     ? null
//                     : () async {
//                   if (viewModel.validateAllFields()) {
//                     final success = await viewModel.signUpUser();
//                     if (success) {
//                       context.push(
//                         '/email',
//                         extra: viewModel.emailController.text.trim(),
//                       );
//                     }
//                   }
//                 },
//
//                 // onPressed: state.isLoading
//                 //     ? null
//                 //     : () async {
//                 //   if (viewModel.validateAllFields()) {
//                 //     await viewModel.signUpUser();
//                 //     if (state.errorMessage == null) {
//                 //       context.push(
//                 //         '/email',
//                 //         extra: viewModel.emailController.text.trim(),
//                 //       );
//                 //     }
//                 //   }
//                 // },
//               ),
//
//
//               50.verticalSpace,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/widgets/app_text_field.dart';
import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
import '../viewmodel/signup_viewmodel.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fieldsFadeAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _fieldsFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeIn),
      ),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(signUpViewModelProvider);
    final viewModel = ref.read(signUpViewModelProvider.notifier);

    if (state.errorMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    state.errorMessage!,
                    style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
            backgroundColor: AppColors.secondary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: EdgeInsets.all(16.w),
            duration: const Duration(seconds: 3),
            elevation: 6,
          ),
        );
        viewModel.clearError();
      });
    }

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              AppColors.background.withOpacity(0.5),
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Elegant Back Button
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => context.pop(),
                        borderRadius: BorderRadius.circular(30),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.12),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 20,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  /// Modern Brand Section - Compact Logo
                  SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Row(
                        children: [
                          /// Sleek Compact Logo
                          Container(
                            height: 56.h,
                            width: 56.h,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  AppColors.primary,
                                  AppColors.primary.withOpacity(0.85),
                                  AppColors.secondary,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.secondary.withOpacity(0.3),
                                  blurRadius: 20,
                                  offset: const Offset(0, 8),
                                  spreadRadius: -3,
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(12.h),
                              child: Image.asset(
                                'assets/images/AppIcon.png',
                                fit: BoxFit.contain,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          SizedBox(width: 16.w),

                          /// Brand Name
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ShaderMask(
                                shaderCallback: (bounds) => LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary,
                                  ],
                                ).createShader(bounds),
                                child: Text(
                                  'Onexhib',
                                  style: TextStyle(
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ),
                              Text(
                                'Exhibition Experience',
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textLight.withOpacity(0.7),
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  /// Headline Section
                  SlideTransition(
                    position: _slideAnimation,
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.primary.withOpacity(0.85),
                                AppColors.secondary,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(
                              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                            ),
                            child: Text(
                              'Create Account',
                              style: TextStyle(
                                fontSize: 38.sp,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: -1,
                                height: 1.2,
                              ),
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'Sign up to get started with exhibitions',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textLight,
                              letterSpacing: 0.2,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 36.h),

                  /// Form Fields with Staggered Animation
                  FadeTransition(
                    opacity: _fieldsFadeAnimation,
                    child: Column(
                      children: [
                        /// Full Name Field
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          child: AppTextField(
                            controller: viewModel.nameController,
                            label: "Full Name",
                            hint: "Enter your full name",
                            icon: Icons.person_outline,
                            errorText: state.nameError,
                            backgroundColor: Colors.white,
                            borderRadius: 20,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 18,
                            ),
                          ),
                        ),

                        SizedBox(height: 16.h),

                        /// Phone Number Field
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          child: AppTextField(
                            controller: viewModel.phoneController,
                            label: "Phone Number",
                            hint: "Enter your phone number",
                            icon: Icons.phone_outlined,
                            errorText: state.phoneError,
                            backgroundColor: Colors.white,
                            borderRadius: 20,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 18,
                            ),
                          ),
                        ),

                        SizedBox(height: 16.h),

                        /// Email Field
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          child: AppTextField(
                            controller: viewModel.emailController,
                            label: "Email",
                            hint: "name@example.com",
                            icon: Icons.email_outlined,
                            errorText: state.emailError,
                            backgroundColor: Colors.white,
                            borderRadius: 20,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 18,
                            ),
                          ),
                        ),

                        SizedBox(height: 16.h),

                        /// Password Field
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 20,
                                offset: const Offset(0, 4),
                                spreadRadius: -2,
                              ),
                            ],
                          ),
                          child: AppTextField(
                            controller: viewModel.passwordController,
                            label: "Password",
                            hint: "Create a password",
                            isPassword: true,
                            isPasswordVisible: state.isPasswordVisible,
                            onTogglePassword: viewModel.togglePasswordVisibility,
                            icon: Icons.lock_outline,
                            errorText: state.passwordError,
                            backgroundColor: Colors.white,
                            borderRadius: 20,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 18,
                            ),
                          ),
                        ),

                        SizedBox(height: 28.h),

                        /// Continue Button
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondary.withOpacity(0.35),
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                                spreadRadius: -5,
                              ),
                            ],
                          ),
                          child: PrimaryButton(
                            text: state.isLoading ? "Creating Account..." : "Continue",
                            isLoading: state.isLoading,
                            onPressed: state.isLoading
                                ? null
                                : () async {
                              if (viewModel.validateAllFields()) {
                                final success = await viewModel.signUpUser();
                                if (success) {
                                  context.push(
                                    '/email',
                                    extra: viewModel.emailController.text.trim(),
                                  );
                                }
                              }
                            },
                          ),
                        ),

                        SizedBox(height: 28.h),

                        /// Terms and Privacy Note
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.w),
                          child: Text(
                            'By continuing, you agree to our Terms of Service and Privacy Policy',
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.textLight.withOpacity(0.7),
                              height: 1.5,
                              letterSpacing: 0.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        SizedBox(height: 32.h),

                        /// Elegant Divider
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      AppColors.textLight.withOpacity(0.25),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Text(
                                'or',
                                style: TextStyle(
                                  color: AppColors.textLight.withOpacity(0.6),
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 1,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.textLight.withOpacity(0.25),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 32.h),

                        /// Login Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account? ",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: AppColors.textLight,
                                letterSpacing: 0.2,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => context.push('/login'),
                              child: Text(
                                'Log In',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.secondary,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 32.h),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
