// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/features/auth/data/product_repository.dart';
// import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';
//
// final productRepositoryProvider = Provider<ProductRepository>((ref) {
//   return ProductRepository();
// });
//
// final productListProvider =
// FutureProvider.family<List<Product>, String>((ref, companyId) async {
//   final repo = ref.read(productRepositoryProvider);
//   return repo.fetchProductsByCompany(companyId);
// });

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/product_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/product_model.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final productListProvider =
FutureProvider.family<List<Product>, String>((ref, companyId) async {
  final repo = ref.read(productRepositoryProvider);
  return repo.fetchProductsByCompany(companyId);
});

final productDetailProvider =
FutureProvider.family<Product, String>((ref, productId) async {
  final repo = ref.read(productRepositoryProvider);
  return repo.fetchProductDetail(productId);
});
