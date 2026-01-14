// import 'package:dio/dio.dart';
// import 'package:riverpod_sm_practise/core/network/api_constants.dart';
// import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';
//
// class ProductRepository {
//   final Dio _dio = Dio();
//
//   Future<List<Product>> fetchProductsByCompany(String companyId) async {
//     final url = "${ApiConstants.baseApi}/api/product/$companyId";
//     print("📡 Fetching products for companyId: $companyId");
//
//     final response = await _dio.get(url);
//
//     if (response.statusCode == 200) {
//       final data = response.data;
//       print("✅ Got products: ${data.length} items");
//
//       return (data as List).map((json) => Product.fromJson(json)).toList();
//     } else {
//       throw Exception("Failed to fetch products: ${response.statusCode}");
//     }
//   }
// }

import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';

class ProductRepository {
  final Dio _dio = Dio();

  Future<List<Product>> fetchProductsByCompany(String companyId) async {
   // final url = "${ApiConstants.baseApi}/api/product/$companyId";
    final url = "${ApiConstants.productlist}$companyId";
    final response = await _dio.get(url);
    if (response.statusCode == 200) {
      final data = response.data as List;
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception("Failed to fetch products");
    }
  }

  Future<Product> fetchProductDetail(String productId) async {
   // final url = "${ApiConstants.baseApi}/api/product/detail/$productId";
    final url = "${ApiConstants.productdetail}$productId";
    final response = await _dio.get(url);
    if (response.statusCode == 200) {
      return Product.fromJson(response.data);
    } else {
      throw Exception("Failed to fetch product detail");
    }
  }
}

