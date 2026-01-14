// lib/features/auth/data/signup_repository.dart
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

class SignUpRepository {
  final ApiClient apiClient;
  SignUpRepository(this.apiClient);

  Future<bool> signUp({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    final data = {
      'name': name,
      'email': email,
      'pass': password,
      'mobile_number': phone,
    };

   // final response = await apiClient.post(ApiConstants.signUp, data);

    // if (response.statusCode == 200 || response.statusCode == 201) {
    //   return true;
    // } else {
    //   throw Exception('Signup failed: ${response.statusMessage}');
    // }
    final response = await apiClient.post(ApiConstants.signUp, data);

    final responseData = response.data;
    print("Base URL: ${apiClient.baseUrl}");

    if (response.statusCode == 201 && responseData['message'] == "New user created successfully") {
      return true; // ✅ New user created → go to next screen
    } else if (responseData['message'] == "Allready user exist") {
      throw Exception("User already exists. Please login or use another email.");
    } else {
      throw Exception(responseData['message'] ?? "Signup failed. Please try again.");
    }

}
}

