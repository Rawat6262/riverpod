import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/company_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';
import '../../../../core/network/api_client.dart';

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final companyRepositoryProvider = Provider<CompanyRepository>((ref) {
  final api = ref.read(apiClientProvider);
  return CompanyRepository();
});

final companyListProvider =
FutureProvider.family<List<Company>, String>((ref, exhibitionId) async {
  final repo = ref.read(companyRepositoryProvider);
  return await repo.fetchCompanies(exhibitionId);
});


// Fetch single company
final companyDetailProvider =
FutureProvider.family<Company, String>((ref, companyId) async {
  final repo = ref.read(companyRepositoryProvider);
  return await repo.fetchCompanyById(companyId);
});

