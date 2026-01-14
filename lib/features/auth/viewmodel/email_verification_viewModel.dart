// // email_verification_viewmodel.dart
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// class EmailVerificationState {
//   final String otp;
//   final bool isLoading;
//   final bool isOtpComplete;
//
//   const EmailVerificationState({
//     this.otp = "",
//     this.isLoading = false,
//     this.isOtpComplete = false,
//   });
//
//   EmailVerificationState copyWith({
//     String? otp,
//     bool? isLoading,
//     bool? isOtpComplete,
//   }) {
//     return EmailVerificationState(
//       otp: otp ?? this.otp,
//       isLoading: isLoading ?? this.isLoading,
//       isOtpComplete: isOtpComplete ?? this.isOtpComplete,
//     );
//   }
// }
//
// class EmailVerificationViewModel
//     extends StateNotifier<EmailVerificationState> {
//   EmailVerificationViewModel() : super(const EmailVerificationState());
//
//   void onOtpChanged(String value) {
//     state = state.copyWith(
//       otp: value,
//       isOtpComplete: value.length == 6,
//     );
//   }
//
//   Future<void> verifyOtp() async {
//     state = state.copyWith(isLoading: true);
//     await Future.delayed(const Duration(seconds: 2)); // simulate API call
//     state = state.copyWith(isLoading: false);
//   }
// }
//
// final emailVerificationProvider = StateNotifierProvider<
//     EmailVerificationViewModel, EmailVerificationState>(
//       (ref) => EmailVerificationViewModel(),
// );


import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';


class EmailVerificationState {
  final bool isLoading;
  final String otp;
  final String? errorMessage;

  const EmailVerificationState({
    this.isLoading = false,
    this.otp = '',
    this.errorMessage,
  });

  EmailVerificationState copyWith({
    bool? isLoading,
    String? otp,
    String? errorMessage,
  }) {
    return EmailVerificationState(
      isLoading: isLoading ?? this.isLoading,
      otp: otp ?? this.otp,
      errorMessage: errorMessage,
    );
  }
}

class EmailVerificationViewModel extends StateNotifier<EmailVerificationState> {
  EmailVerificationViewModel() : super(const EmailVerificationState());

  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
  ));

  /// ✅ Update OTP value when user types
  void onOtpChanged(String value) {
    state = state.copyWith(otp: value);
  }

  /// ✅ Verify OTP with backend
 //  Future<bool> verifyOtp(String otp) async {
 //    if (otp.isEmpty || otp.length < 6) {
 //      state = state.copyWith(errorMessage: "Please enter a valid 6-digit OTP");
 //      return false;
 //    }
 //
 //    try {
 //      state = state.copyWith(isLoading: true, errorMessage: null);
 //
 //      final formData = FormData.fromMap({
 //        'otp': int.tryParse(otp) ?? 0,
 //      });
 //      print("123456");
 //      final response = await _dio.post(ApiConstants.verifyOtp, data: formData);
 // print("123456${response}");
 //
 //      if (response.statusCode == 200) {
 //        final rawData = response.data;
 //
 //        // ✅ Ensure response is decoded properly
 //        final Map<String, dynamic> data =
 //        rawData is String ? _safeDecodeJson(rawData) : rawData;
 //
 //        // final result = data['finalresult'];
 //        // final bool isApproved = result is Map && result['isapproved'] == true;
 //
 //        final result = data['finalresult'];
 //        final bool isApproved =
 //            result is Map && (result['isapproved'] == true || result['isapproved'] == "true");
 //
 //
 //        if (isApproved) {
 //          state = state.copyWith(isLoading: false);
 //          return true;
 //        } else {
 //          state = state.copyWith(
 //            isLoading: false,
 //            errorMessage: data['message'] ?? "OTP not approved",
 //          );
 //          return false;
 //        }
 //      } else {
 //        print("sdceasvegrsdb${response.statusCode}");
 //        state = state.copyWith(
 //          isLoading: false,
 //          errorMessage: "Unexpected server response: ${response.statusCode}",
 //        );
 //        return false;
 //      }
 //    } on DioException catch (e) {
 //
 //      final msg = e.response?.data is Map
 //          ? e.response?.data['message']
 //          : "Failed to verify OTP. Please check your connection.";
 //      state = state.copyWith(isLoading: false, errorMessage: msg);
 //      print("object${msg}");
 //      return false;
 //    } catch (e) {
 //      state = state.copyWith(
 //        isLoading: false,
 //        errorMessage: "Unexpected error: $e",
 //      );
 //      return false;
 //    }
 //  }

  Future<bool> verifyOtp(String otp) async {
    if (otp.isEmpty || otp.length < 6) {
      state = state.copyWith(errorMessage: "Please enter a valid 6-digit OTP");
      return false;
    }
 print("object");
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);

      // ✅ Send as x-www-form-urlencoded
      final data = {
        'otp': int.tryParse(otp) ?? 0,
      };

      final response = await _dio.post(
        ApiConstants.verifyOtp,
        data: data,
        options: Options(
          contentType: Headers.formUrlEncodedContentType, // sets application/x-www-form-urlencoded
        ),
      );

       print("1234567${response}");
      if (response.statusCode == 200) {
        final rawData = response.data;

        // ✅ Ensure response is decoded properly
        final Map<String, dynamic> data =
        rawData is String ? _safeDecodeJson(rawData) : rawData;

        final result = data['finalresult'];
        final bool isApproved =
            result is Map && (result['isapproved'] == true || result['isapproved'] == "true");

        if (isApproved) {
          state = state.copyWith(isLoading: false);
          return true;
        } else {
          state = state.copyWith(
            isLoading: false,
            errorMessage: data['message'] ?? "OTP not approved",
          );
          return false;
        }
      } else {
        state = state.copyWith(
          isLoading: false,
          errorMessage: "Unexpected server response: ${response.statusCode}",
        );
        return false;
      }
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? e.response?.data['message']
          : "Failed to verify OTP. Please check your connection.";
      state = state.copyWith(isLoading: false, errorMessage: msg);
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: "Unexpected error: $e",
      );
      return false;
    }
  }


  /// ✅ Helper: safely decode JSON if needed
  Map<String, dynamic> _safeDecodeJson(String source) {
    try {
      return Map<String, dynamic>.from(jsonDecode(source));
    } catch (_) {
      return {};
    }
  }


  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final emailVerificationProvider = StateNotifierProvider<EmailVerificationViewModel, EmailVerificationState>(
      (ref) => EmailVerificationViewModel(),
);
