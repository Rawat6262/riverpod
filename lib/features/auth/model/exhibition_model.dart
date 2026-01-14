// class Exhibition {
//   final String id;
//   final String exhibitionName;
//   final String addedBy;
//   final String exhibitionAddress;
//   final String category;
//   final String venue;
//   final DateTime startingDate;
//   final DateTime endingDate;
//   final String createdBy;
//   final String aboutExhibition;
//
//   final String? exhibitionUrl; // image
//   final String? layoutUrl;     // PDF
//
//   // Detail-only fields
//   final String? speakers;
//   final String? session;
//   final String? sponsor;
//   final String? privacyPolicy;
//   final String? partners;
//   final String? termsOfService;
//   final String? support;
//
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final int v;
//
//   Exhibition({
//     required this.id,
//     required this.exhibitionName,
//     required this.addedBy,
//     required this.exhibitionAddress,
//     required this.category,
//     required this.venue,
//     required this.startingDate,
//     required this.endingDate,
//     required this.createdBy,
//     required this.aboutExhibition,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.v,
//     this.exhibitionUrl,
//     this.layoutUrl,
//     this.speakers,
//     this.session,
//     this.sponsor,
//     this.privacyPolicy,
//     this.partners,
//     this.termsOfService,
//     this.support,
//   });
//
//   factory Exhibition.fromJson(Map<String, dynamic> json) {
//     return Exhibition(
//       id: json['_id'] ?? '',
//       exhibitionName: json['exhibition_name'] ?? '',
//       addedBy: json['addedBy'] ?? '',
//       exhibitionAddress: json['exhibition_address'] ?? '',
//       category: json['category'] ?? '',
//       venue: json['venue'] ?? '',
//       startingDate: DateTime.parse(json['starting_date']),
//       endingDate: DateTime.parse(json['ending_date']),
//       createdBy: json['createdby'] ?? '',
//       aboutExhibition: json['about_exhibition'] ?? '',
//       exhibitionUrl: json['exhibtion_url'],
//       layoutUrl: json['layout_url'],
//       speakers: json['speakers'],
//       session: json['session'],
//       sponsor: json['sponsor'],
//       privacyPolicy: json['privacy_policy'],
//       partners: json['partners'],
//       termsOfService: json['terms_of_service'],
//       support: json['Support'],
//       createdAt: DateTime.parse(json['createdAt']),
//       updatedAt: DateTime.parse(json['updatedAt']),
//       v: json['__v'] ?? 0,
//     );
//   }
// }


class Exhibition {
  final String id;
  final String exhibitionName;
  final String addedBy;
  final String exhibitionAddress;
  final String category;
  final String venue;
  final DateTime startingDate;
  final DateTime endingDate;
  final String createdBy;
  final String aboutExhibition;

  final String? exhibitionUrl;
  final String? layoutUrl;

  final String? speakers;
  final String? session;
  final String? sponsor;
  final String? privacyPolicy;
  final String? partners;
  final String? termsOfService;
  final String? support;
  final String? email;

  final DateTime createdAt;
  final DateTime updatedAt;
  final int v;

  Exhibition({
    required this.id,
    required this.exhibitionName,
    required this.addedBy,
    required this.exhibitionAddress,
    required this.category,
    required this.venue,
    required this.startingDate,
    required this.endingDate,
    required this.createdBy,
    required this.aboutExhibition,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
    this.exhibitionUrl,
    this.layoutUrl,
    this.speakers,
    this.session,
    this.sponsor,
    this.privacyPolicy,
    this.partners,
    this.termsOfService,
    this.support,
    this.email,
  });

  /// ✅ THIS IS WHAT YOU WERE MISSING
  factory Exhibition.fromJson(Map<String, dynamic> json) {
    return Exhibition(
      id: json['_id'] ?? '',
      exhibitionName: json['exhibition_name'] ?? '',
      addedBy: json['addedBy'] ?? '',
      exhibitionAddress: json['exhibition_address'] ?? '',
      category: json['category'] ?? '',
      venue: json['venue'] ?? '',
      startingDate: DateTime.parse(json['starting_date']),
      endingDate: DateTime.parse(json['ending_date']),
      createdBy: json['createdby'] ?? '',
      aboutExhibition: json['about_exhibition'] ?? '',
      exhibitionUrl: json['exhibtion_url'],
      layoutUrl: json['layout_url'],
      speakers: json['speakers'],
      session: json['session'],
      sponsor: json['sponsor'],
      privacyPolicy: json['privacy_policy'],
      partners: json['partners'],
      termsOfService: json['terms_of_service'],
      support: json['Support'],
      email: json['email'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      v: json['__v'] ?? 0,
      );
  }
}
