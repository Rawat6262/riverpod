// email_verification_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/email_verification_viewModel.dart';
import '../../../../../core/widgets/primary_button.dart';
// import '../../../../congratulatescreen.dart'; // <-- fix path

class EmailVerificationScreen extends ConsumerWidget {
  final String email; // Pass email dynamically

  // const EmailVerificationScreen({super.key, required this.email});
  const EmailVerificationScreen({super.key, required this.email});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(emailVerificationProvider);
    final viewModel = ref.read(emailVerificationProvider.notifier);

    final defaultPinTheme = PinTheme(
      width: 50.w,
      height: 60.h,
      textStyle: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 2, color: Colors.blueAccent),
        ),
      ),
    );

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Back button + progress bar
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black87),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: 0.5,
                      backgroundColor: Colors.grey.shade200,
                      color: Colors.blueAccent,
                      minHeight: 3.h,
                    ),
                  ),
                ],
              ),
              40.verticalSpace,

              /// Title
              Text(
                "Confirm your email",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              10.verticalSpace,

              /// Subtitle (dynamic email)
              Text(
                "We sent a 6-digit code to $email",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey,
                ),
              ),
              32.verticalSpace,

              /// OTP Input
              Center(
                child: Pinput(
                  length: 6,
                  defaultPinTheme: defaultPinTheme,
                  onChanged: viewModel.onOtpChanged,
                  onCompleted: viewModel.onOtpChanged,
                ),
              ),
              20.verticalSpace,

              /// Resend
              Center(
                child: Text.rich(
                  TextSpan(
                    text: "Didn't get a code? ",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                    children: [
                      TextSpan(
                        text: "Resend",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              60.verticalSpace,

              /// Verify Button

              PrimaryButton(
                text: state.isLoading ? "Verifying..." : "Verify Your Email",
                onPressed: state.isLoading
                    ? null
                    : () async {
                  final success = await viewModel.verifyOtp(state.otp);

                  if (success) {
                    if (context.mounted) {
                      context.push('/conratulations');
                    }
                  } else {
                    if (state.errorMessage != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage!),
                          backgroundColor: Colors.red,
                        ),
                      );
                      viewModel.clearError();
                    }
                  }
                },
              ),


              // PrimaryButton(
              //   text: state.isLoading ? "Verifying..." : "Verify Your Email",
              //   onPressed: () => context.push('/conratulations')
              // ),
              20.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
