// import 'package:flutter/material.dart';
//
// class PrimaryButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;
//   final bool isLoading;
//   final double? width;
//   final double height;
//   final Color? backgroundColor;
//   final Color? textColor;
//   final double borderRadius;
//   final EdgeInsetsGeometry? padding;
//   final bool isOutlined; // For outlined button style (like "Log In")
//   final Color? borderColor;
//
//   const PrimaryButton({
//     Key? key,
//     required this.text,
//     required this.onPressed,
//     this.isLoading = false,
//     this.width,
//     this.height = 56,
//     this.backgroundColor,
//     this.textColor,
//     this.borderRadius = 30,
//     this.padding,
//     this.isOutlined = false,
//     this.borderColor,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final defaultBlue = const Color(0xFF4169E1);
//
//     return SizedBox(
//       width: width ?? double.infinity,
//       height: height,
//       child: isOutlined
//           ? OutlinedButton(
//         onPressed: isLoading ? null : onPressed,
//         style: OutlinedButton.styleFrom(
//           side: BorderSide(
//             color: borderColor ?? defaultBlue,
//             width: 1.5,
//           ),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(borderRadius),
//           ),
//           padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//         ),
//         child: isLoading
//             ? SizedBox(
//           height: 20,
//           width: 20,
//           child: CircularProgressIndicator(
//             strokeWidth: 2,
//             valueColor: AlwaysStoppedAnimation<Color>(
//               borderColor ?? defaultBlue,
//             ),
//           ),
//         )
//             : Text(
//           text,
//           style: TextStyle(
//             color: textColor ?? defaultBlue,
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       )
//           : ElevatedButton(
//         onPressed: isLoading ? null : onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: backgroundColor ?? defaultBlue,
//           disabledBackgroundColor: (backgroundColor ?? defaultBlue).withOpacity(0.6),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(borderRadius),
//           ),
//           padding: padding ?? const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//           elevation: 0,
//         ),
//         child: isLoading
//             ? const SizedBox(
//           height: 20,
//           width: 20,
//           child: CircularProgressIndicator(
//             strokeWidth: 2,
//             valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//           ),
//         )
//             : Text(
//           text,
//           style: TextStyle(
//             color: textColor ?? Colors.white,
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:riverpod_sm_practise/core/theme/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;

  const PrimaryButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final gradient = LinearGradient(
      colors: [AppColors.primary, AppColors.secondary],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: isOutlined
          ? OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.secondary, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: isLoading
            ? CircularProgressIndicator(color: AppColors.secondary)
            : Text(
          text,
          style: TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      )
          : ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 5,
          shadowColor: AppColors.secondary.withOpacity(0.3),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Container(
            alignment: Alignment.center,
            child: isLoading
                ? CircularProgressIndicator(color: Colors.white)
                : Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


