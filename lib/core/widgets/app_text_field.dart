// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class AppTextField extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final String hint;
//   final IconData icon;
//   final bool isPassword;
//   final bool isPasswordVisible;
//   final VoidCallback? onTogglePassword;
//   final TextInputType keyboardType;
//   final Function(String)? onChanged;
//
//   const AppTextField({
//     super.key,
//     required this.controller,
//     required this.label,
//     required this.hint,
//     required this.icon,
//     this.isPassword = false,
//     this.isPasswordVisible = false,
//     this.onTogglePassword,
//     this.keyboardType = TextInputType.text,
//     this.onChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 14.sp,
//             fontWeight: FontWeight.w500,
//             color: Colors.grey[700],
//           ),
//         ),
//         8.verticalSpace,
//         Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12.r),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.1),
//                 blurRadius: 10,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: TextField(
//             controller: controller,
//             keyboardType: keyboardType,
//             obscureText: isPassword && !isPasswordVisible,
//             onChanged: onChanged,
//             style: TextStyle(fontSize: 14.sp, color: Colors.black87),
//             decoration: InputDecoration(
//               hintText: hint,
//               hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
//               prefixIcon: Icon(icon, color: Colors.grey[400], size: 20),
//               suffixIcon: isPassword
//                   ? IconButton(
//                 icon: Icon(
//                   isPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
//                   color: Colors.grey[400],
//                   size: 20,
//                 ),
//                 onPressed: onTogglePassword,
//               )
//                   : null,
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12.r),
//                 borderSide: BorderSide.none,
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12.r),
//                 borderSide: const BorderSide(color: Color(0xFF5B7FFF), width: 1.5),
//               ),
//               contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//             ),
//           ),
//         ),
//         20.verticalSpace,
//       ],
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword;
  final bool isPasswordVisible;
  final VoidCallback? onTogglePassword;
  final TextInputType keyboardType;
  final Function(String)? onChanged;
  final String? errorText; // 👈 add this

  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.onTogglePassword,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.errorText, required Color backgroundColor, required int borderRadius, required EdgeInsets contentPadding, // 👈 add this
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700])),
        8.verticalSpace,
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: isPassword && !isPasswordVisible,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: Colors.grey[400]),
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(
                isPasswordVisible
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: onTogglePassword,
            )
                : null,
            errorText: errorText, // 👈 show inline error here
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        20.verticalSpace,
      ],
    );
  }
}
