// import 'package:riverpod_sm_practise/core/network/api_constants.dart';
//
// import '../../../core/network/api_client.dart';
// import '../model/exhibition_model.dart';
//
// class ExhibitionRepository {
//   final ApiClient _apiClient;
//   ExhibitionRepository(this._apiClient);
//
//   Future<List<Exhibition>> fetchExhibitions() async {
//     final response = await _apiClient.get("${ApiConstants.exhibitionsEndpoint}");
//     final data = response.data as List;
//     print("Base URL of Exhibition: ${_apiClient.baseUrl}");
//     return data.map((json) => Exhibition.fromJson(json)).toList();
//   }
//
//   /// Optional: Get image from filename + path
//   String getImageUrl(String path) {
//     // Fix Windows-style backslashes
//     final cleanPath = path.replaceAll("\\", "/");
//     return "http://10.0.2.2:8000/$cleanPath";
//   }
// }



import '../../../core/network/api_client.dart';
import '../../../core/network/api_constants.dart';
import '../model/exhibition_model.dart';

class ExhibitionRepository {
  final ApiClient _apiClient;
  ExhibitionRepository(this._apiClient);

  /// GET: Exhibition List
  Future<List<Exhibition>> fetchExhibitions() async {
    final response = await _apiClient.get(ApiConstants.exhibitionsEndpoint);
    final data = response.data as List;
    return data.map((e) => Exhibition.fromJson(e)).toList();
  }

  /// POST: Exhibition Detail
  Future<Exhibition> fetchExhibitionDetail(String id) async {
    final response = await _apiClient.post(
      ApiConstants.exhibitiondetail,
      {"id": id},
    );
    return Exhibition.fromJson(response.data);
  }
}
