// // lib/core/network/api_client.dart
// import 'package:dio/dio.dart';
// import 'api_constants.dart';
//
// class ApiClient {
//   final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: ApiConstants.baseUrl,
//       connectTimeout: const Duration(seconds: 10),
//       receiveTimeout: const Duration(seconds: 10),
//       headers: {
//         'Content-Type': 'application/x-www-form-urlencoded',
//       },
//     ),
//   );
//
//   ApiClient() {
//     _dio.interceptors.add(LogInterceptor(
//       requestBody: true,
//       responseBody: true,
//     ));
//   }
//
//   Future<Response> post(String endpoint, Map<String, dynamic> data) async {
//     try {
//       return await _dio.post(endpoint, data: FormData.fromMap(data));
//     } on DioException catch (e) {
//       throw Exception(e.response?.data ?? e.message);
//     }
//   }
// }





// lib/core/network/api_client.dart
// import 'package:dio/dio.dart';
// import 'api_constants.dart';
//
// class ApiClient {
//   final Dio _dio;
//
//   ApiClient({String? baseUrl})
//       : _dio = Dio(BaseOptions(
//     baseUrl: baseUrl ?? ApiConstants.baseApi,
//     connectTimeout: const Duration(seconds: 15),
//     receiveTimeout: const Duration(seconds: 15),
//     headers: {'Content-Type': 'application/json'},
//   )) {
//     _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
//   }
//
//   Future<Response> get(String endpoint, {Map<String, dynamic>? queryParameters}) async {
//     try {
//       return await _dio.get(endpoint, queryParameters: queryParameters);
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//   Future<Response> post(String endpoint, dynamic data) async {
//     try {
//       return await _dio.post(endpoint, data: data);
//     } on DioException catch (e) {
//       throw _handleDioError(e);
//     }
//   }
//
//   Exception _handleDioError(DioException e) {
//     if (e.type == DioExceptionType.connectionTimeout) {
//       return Exception("Connection timeout. Please try again.");
//     } else if (e.type == DioExceptionType.receiveTimeout) {
//       return Exception("Receive timeout. Please try again.");
//     } else if (e.type == DioExceptionType.connectionError) {
//       return Exception("Unable to connect to server. Check your network.");
//     } else {
//       final msg = e.response?.data is Map ? e.response?.data['message'] : e.message;
//       return Exception(msg ?? "Unexpected network error.");
//     }
//   }
// }



import 'package:dio/dio.dart';
import 'api_constants.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({String? baseUrl})
      : _dio = Dio(BaseOptions(
    baseUrl: baseUrl ?? ApiConstants.baseApi,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    headers: {'Content-Type': 'application/json'},
  )) {
    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  Future<Response> get(String endpoint, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(endpoint, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Future<Response> post(String endpoint, dynamic data) async {
    try {
      return await _dio.post(endpoint, data: data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) {
      return Exception("Connection timeout. Please try again.");
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return Exception("Receive timeout. Please try again.");
    } else if (e.type == DioExceptionType.connectionError) {
      return Exception("Unable to connect to server. Check your network.");
    } else {
      final msg = e.response?.data is Map ? e.response?.data['message'] : e.message;
      return Exception(msg ?? "Unexpected network error.");
    }
  }

  // 👇 Add this getter
  String get baseUrl => _dio.options.baseUrl;
}
