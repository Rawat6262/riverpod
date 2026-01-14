import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/features/auth/data/exhibition_repository.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final exhibitionRepositoryProvider =
Provider<ExhibitionRepository>((ref) {
  return ExhibitionRepository(ref.read(apiClientProvider));
});
