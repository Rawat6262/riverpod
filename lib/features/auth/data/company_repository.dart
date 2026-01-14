import 'package:dio/dio.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/company_modeel.dart';

class CompanyRepository {
  final Dio _dio = Dio();

  Future<List<Company>> fetchCompanies(String exhibitionId) async {
   // final url = "${ApiConstants.baseApi}${ApiConstants.companylist}$exhibitionId";
    final url = "${ApiConstants.companylist}$exhibitionId";
    print("📡 Fetching companies for exhibitionId: $exhibitionId");

    final response = await _dio.get(url);
    print("Base URL for company: $url");
    // ✅ FIX: Use response.data, not response
    if (response.statusCode == 200) {
      final data = response.data; // should be a List
      print("✅ Got company list: ${data.length} items");

      return (data as List)
          .map((json) => Company.fromJson(json))
          .toList();
    } else {
      throw Exception("Failed to fetch companies: ${response.statusCode}");
    }
  }

  // company_repository.dart
  Future<Company> fetchCompanyById(String companyId) async {
   // final url = "${ApiConstants.baseApi}/api/company/addproduct/$companyId";
    final url = "${ApiConstants.companydetail}$companyId";

    print("📡 Fetching company detail for: $companyId");

    final response = await _dio.get(url);

    if (response.statusCode == 200) {
      final data = response.data;
      print("✅ Company detail: $data");
      return Company.fromJson(data);
    } else {
      throw Exception("Failed to fetch company detail: ${response.statusCode}");
    }
  }
}
