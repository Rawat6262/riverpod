import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';

class LoginRepository {
  final ApiClient apiClient;
  LoginRepository(this.apiClient);

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  })
  async {
    final data = {
      'email': email,
      'pass': password,
    };

    final response = await apiClient.post(ApiConstants.login, data);
     final responseData = response.data;
    print("Base URL: ${apiClient.baseUrl}");
     if (response.statusCode == 200 && responseData['message'] == "Login successful") {
       return responseData;

     } else {
       throw Exception(responseData['message'] ?? "Invalid credentials");
     }
  }
}
