// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:dio/dio.dart';
// import 'package:riverpod_sm_practise/core/network/api_constants.dart';
// import '../model/exhibition_model.dart';
//
// final exhibitionDetailProvider =
// StateNotifierProvider.family<ExhibitionDetailViewModel, AsyncValue<Exhibition>, String>(
//       (ref, id) => ExhibitionDetailViewModel(id),
// );
//
// class ExhibitionDetailViewModel extends StateNotifier<AsyncValue<Exhibition>> {
//   final String id;
//   ExhibitionDetailViewModel(this.id) : super(const AsyncValue.loading()) {
//     fetchExhibitionDetail();
//   }
//
//   final Dio _dio = Dio(BaseOptions(baseUrl: "https://onexhib-backend.vercel.app"));
//
//   Future<void> fetchExhibitionDetail() async {
//     try {
//       final response = await _dio.post('${ApiConstants.exhibitiondetail}', data: {"id": id});
//       final data = response.data;
//       final exhibition = Exhibition.fromJson(data);
//       state = AsyncValue.data(exhibition);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
// }
//



import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/features/auth/data/exhibition_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/exhibition_viewmodel.dart';

final exhibitionDetailProvider = StateNotifierProvider.family<
    ExhibitionDetailViewModel, AsyncValue<Exhibition>, String>((ref, id) {
  return ExhibitionDetailViewModel(ref.read(exhibitionRepositoryProvider), id);
});

class ExhibitionDetailViewModel
    extends StateNotifier<AsyncValue<Exhibition>> {
  final ExhibitionRepository _repository;
  final String id;

  ExhibitionDetailViewModel(this._repository, this.id)
      : super(const AsyncValue.loading()) {
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    try {
      final exhibition = await _repository.fetchExhibitionDetail(id);
      state = AsyncValue.data(exhibition);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
