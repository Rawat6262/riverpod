// congratulations_screen.dart
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:riverpod_sm_practise/core/widgets/confetti_particular.dart';
// import 'package:riverpod_sm_practise/features/auth/viewmodel/congratulation_screen_viewModel.dart';
// import '../../../../../core/widgets/primary_button.dart';
// // import '../widgets/illustration_painter.dart';
//
// class CongratulationsScreen extends ConsumerStatefulWidget {
//   const CongratulationsScreen({super.key});
//
//   @override
//   ConsumerState<CongratulationsScreen> createState() => _CongratulationsScreenState();
// }
//
// class _CongratulationsScreenState extends ConsumerState<CongratulationsScreen>
//     with TickerProviderStateMixin {
//
//   @override
//   Widget build(BuildContext context) {
//     final viewModel = ref.watch(congratulationsProvider(this).notifier);
//     final state = ref.watch(congratulationsProvider(this));
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FA),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF8F9FA),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back_ios, color: Colors.black54, size: 20),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: Container(
//           height: 4.h,
//           decoration: BoxDecoration(
//             color: const Color(0xFF4F46E5),
//             borderRadius: BorderRadius.circular(2),
//           ),
//         ),
//         centerTitle: false,
//         titleSpacing: 0,
//       ),
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.all(24.w),
//           child: Column(
//             children: [
//               40.verticalSpace,
//
//               /// Illustration with confetti
//               Expanded(
//                 flex: 3,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     ...List.generate(
//                       15,
//                           (index) => ConfettiParticle(
//                         index: index,
//                         controller: viewModel.confettiController,
//                       ),
//                     ),
//                     FadeTransition(
//                       opacity: state.fadeAnimation,
//                       child: ScaleTransition(
//                         scale: state.scaleAnimation,
//                         child: SizedBox(
//                           width: 280.w,
//                           height: 280.h,
//                           child: CustomPaint(
//                             //painter: IllustrationPainter(),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               /// Text content
//               Expanded(
//                 flex: 1,
//                 child: Column(
//                   children: [
//                     FadeTransition(
//                       opacity: state.fadeAnimation,
//                       child: Text(
//                         'Congratulations!',
//                         style: TextStyle(
//                           fontSize: 28.sp,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ),
//                     16.verticalSpace,
//                     FadeTransition(
//                       opacity: state.fadeAnimation,
//                       child: Text(
//                         "We are happy to have you, it's time to send, receive and track your expense",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: 16.sp,
//                           color: Colors.black54,
//                           height: 1.5,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               /// Continue button
//               FadeTransition(
//                 opacity: state.fadeAnimation,
//                 child: PrimaryButton(
//                   text: "Continue",
//                   onPressed: () {
//                     // Navigate to next screen
//                   },
//                 ),
//               ),
//               40.verticalSpace,
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }



// congratulations_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/core/widgets/confetti_particular.dart';
import 'package:riverpod_sm_practise/core/widgets/illustrationPainter.dart';
import 'package:riverpod_sm_practise/core/widgets/primary_button.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/congratulation_screen_viewModel.dart';
import '';

class CongratulationsScreen extends ConsumerStatefulWidget {
  const CongratulationsScreen({super.key});

  @override
  ConsumerState<CongratulationsScreen> createState() => _CongratulationsScreenState();
}

class _CongratulationsScreenState extends ConsumerState<CongratulationsScreen>
    with TickerProviderStateMixin {

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(congratulationsProvider(this).notifier);
    final state = ref.watch(congratulationsProvider(this));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FA),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black54, size: 20.sp),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Container(
          height: 4.h,
          decoration: BoxDecoration(
            color: const Color(0xFF4F46E5),
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              SizedBox(height: 40.h),

              /// Illustration with confetti
              Expanded(
                flex: 3,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Confetti particles
                    ...List.generate(
                      15,
                          (index) => ConfettiParticle(
                        index: index,
                        controller: viewModel.confettiController,
                      ),
                    ),

                    // Main illustration
                    FadeTransition(
                      opacity: state.fadeAnimation,
                      child: ScaleTransition(
                        scale: state.scaleAnimation,
                        child: SizedBox(
                          width: 280.w,
                          height: 280.h,
                          child: CustomPaint(
                            painter: IllustrationPainter(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// Text content
              Expanded(
                flex: 1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeTransition(
                      opacity: state.fadeAnimation,
                      child: Text(
                        'Congratulations!',
                        style: TextStyle(
                          fontSize: 28.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    FadeTransition(
                      opacity: state.fadeAnimation,
                      child: Text(
                        "We are happy to have you, it's time to send, receive and track your expense",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              /// Continue button
              FadeTransition(
                opacity: state.fadeAnimation,
                child: PrimaryButton(
                  text: "Continue",

                    onPressed: () => context.push('/exhibition')
                    // Navigate to next screen

                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }
}