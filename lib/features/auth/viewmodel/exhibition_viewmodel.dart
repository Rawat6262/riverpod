// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_sm_practise/core/network/api_client.dart';
// import '../data/exhibition_repository.dart';
// import '../model/exhibition_model.dart';
//
// class ExhibitionState {
//   final bool isLoading;
//   final String? error;
//   final List<Exhibition> exhibitions;
//
//   ExhibitionState({
//     this.isLoading = false,
//     this.error,
//     this.exhibitions = const [],
//   });
//
//   ExhibitionState copyWith({
//     bool? isLoading,
//     String? error,
//     List<Exhibition>? exhibitions,
//   }) {
//     return ExhibitionState(
//       isLoading: isLoading ?? this.isLoading,
//       error: error ?? this.error,
//       exhibitions: exhibitions ?? this.exhibitions,
//     );
//   }
// }
//
// class ExhibitionViewModel extends StateNotifier<ExhibitionState> {
//   final ExhibitionRepository _repository;
//   ExhibitionViewModel(this._repository) : super(ExhibitionState());
//
//   /// Fetch exhibitions from API
//   Future<void> fetchExhibitions() async {
//     state = state.copyWith(isLoading: true, error: null);
//     try {
//       final list = await _repository.fetchExhibitions();
//       state = state.copyWith(isLoading: false, exhibitions: list);
//     } catch (e) {
//       state = state.copyWith(isLoading: false, error: e.toString());
//     }
//   }
//
//   /// ✅ For the banner slider — returns all events
//   List<Exhibition> get allEvents => state.exhibitions;
//
//   /// ✅ Events where current date is between start and end dates
//   List<Exhibition> get ongoingEvents {
//     final now = DateTime.now();
//     return state.exhibitions.where((e) {
//       return e.startingDate.isBefore(now) && e.endingDate.isAfter(now);
//     }).toList();
//   }
//
//   /// ✅ Events starting in the future
//   List<Exhibition> get upcomingEvents {
//     final now = DateTime.now();
//     return state.exhibitions.where((e) {
//       return e.startingDate.isAfter(now);
//     }).toList();
//   }
//
//   /// ✅ Events already finished
//   List<Exhibition> get previousEvents {
//     final now = DateTime.now();
//     return state.exhibitions.where((e) {
//       return e.endingDate.isBefore(now);
//     }).toList();
//   }
//
//   /// ✅ Clean image path builder — fixes spaces and backslashes
//   String getImageUrl(String? relativePath) {
//     if (relativePath == null || relativePath.isEmpty) return "";
//     final cleanPath = relativePath
//         .replaceAll('\\', '/') // Windows → web safe
//         .replaceAll(' ', '%20'); // encode spaces
//     return "http://10.0.2.2:8000/$cleanPath";
//   }
//
// }
//
// /// ✅ Riverpod Providers
// final apiClientProvider = Provider((ref) => ApiClient());
//
// final exhibitionRepositoryProvider = Provider(
//       (ref) => ExhibitionRepository(ref.read(apiClientProvider)),
// );
//
// final exhibitionProvider =
// StateNotifierProvider<ExhibitionViewModel, ExhibitionState>(
//       (ref) => ExhibitionViewModel(ref.read(exhibitionRepositoryProvider)),
// );


import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import '../data/exhibition_repository.dart';
import '../model/exhibition_model.dart';

class ExhibitionState {
  final bool isLoading;
  final String? error;
  final List<Exhibition> exhibitions;

  ExhibitionState({
    this.isLoading = false,
    this.error,
    this.exhibitions = const [],
  });

  ExhibitionState copyWith({
    bool? isLoading,
    String? error,
    List<Exhibition>? exhibitions,
  }) {
    return ExhibitionState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      exhibitions: exhibitions ?? this.exhibitions,
    );
  }
}

class ExhibitionViewModel extends StateNotifier<ExhibitionState> {
  final ExhibitionRepository _repository;
  ExhibitionViewModel(this._repository) : super(ExhibitionState());

  /// Fetch exhibitions from API
  Future<void> fetchExhibitions() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final list = await _repository.fetchExhibitions();
      state = state.copyWith(isLoading: false, exhibitions: list);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// ✅ For the banner slider — returns all events
  List<Exhibition> get allEvents => state.exhibitions;

  /// ✅ ONGOING Events: Current date is between start and end date (inclusive)
  /// Example: Today is 25 Oct
  /// - Event: 23 Oct to 25 Oct ✅ (ongoing)
  /// - Event: 24 Oct to 26 Oct ✅ (ongoing)
  /// - Event: 25 Oct to 29 Oct ✅ (ongoing)
  List<Exhibition> get ongoingEvents {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day); // Normalize to midnight

    return state.exhibitions.where((event) {
      final startDate = DateTime(
        event.startingDate.year,
        event.startingDate.month,
        event.startingDate.day,
      );
      final endDate = DateTime(
        event.endingDate.year,
        event.endingDate.month,
        event.endingDate.day,
      );

      // Ongoing: today >= startDate AND today <= endDate
      return (today.isAfter(startDate) || today.isAtSameMomentAs(startDate)) &&
          (today.isBefore(endDate) || today.isAtSameMomentAs(endDate));
    }).toList();
  }

  /// ✅ UPCOMING Events: Starting date is in the future
  /// Example: Today is 25 Oct
  /// - Event: 26 Oct to 29 Oct ✅ (upcoming)
  /// - Event: 27 Oct to 30 Oct ✅ (upcoming)
  List<Exhibition> get upcomingEvents {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return state.exhibitions.where((event) {
      final startDate = DateTime(
        event.startingDate.year,
        event.startingDate.month,
        event.startingDate.day,
      );

      // Upcoming: startDate is after today
      return startDate.isAfter(today);
    }).toList();
  }

  /// ✅ PREVIOUS Events: Ending date has passed
  /// Example: Today is 25 Oct
  /// - Event: 23 Oct to 24 Oct ✅ (previous)
  /// - Event: 20 Oct to 23 Oct ✅ (previous)
  List<Exhibition> get previousEvents {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return state.exhibitions.where((event) {
      final endDate = DateTime(
        event.endingDate.year,
        event.endingDate.month,
        event.endingDate.day,
      );

      // Previous: endDate is before today
      return endDate.isBefore(today);
    }).toList();
  }

  /// ✅ Clean image path builder — fixes spaces and backslashes
  String getImageUrl(String? relativePath) {
    if (relativePath == null || relativePath.isEmpty) return "";
    final cleanPath = relativePath
        .replaceAll('\\', '/') // Windows → web safe
        .replaceAll(' ', '%20'); // encode spaces
   // return "http://10.0.2.2:8000/$cleanPath";
    return "http://10.0.2.2:8000/$cleanPath";
  }
}

/// ✅ Riverpod Providers
final apiClientProvider = Provider((ref) => ApiClient());

final exhibitionRepositoryProvider = Provider(
      (ref) => ExhibitionRepository(ref.read(apiClientProvider)),
);

final exhibitionProvider =
StateNotifierProvider<ExhibitionViewModel, ExhibitionState>(
      (ref) => ExhibitionViewModel(ref.read(exhibitionRepositoryProvider)),
);