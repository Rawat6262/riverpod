// class Company {
//   final String id;
//   final String name;
//   final String email;
//   final String nature;
//   final String address;
//   final String about;
//   final String path;
//   final String filename;
//   final String? CompanyUrl;
//
//   Company({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.nature,
//     required this.address,
//     required this.about,
//     required this.path,
//     required this.filename,
//     this.CompanyUrl,
//   });
//
//   factory Company.fromJson(Map<String, dynamic> json) {
//     return Company(
//       id: json["_id"] ?? "",
//       name: json["company_name"] ?? "",
//       email: json["company_email"] ?? "",
//       nature: json["company_nature"] ?? "",
//       address: json["company_address"] ?? "",
//       about: json["about_company"] ?? "",
//       path: json["path"] ?? "",
//       filename: json["filename"] ?? "",
//       CompanyUrl: json['company_url'],
//     );
//   }
// }



// ===============================================
// FILE 1: company_model.dart (UPDATED)
// ===============================================

class Company {
  final String id;
  final String name;
  final String email;
  final String nature;
  final String phoneNumber;
  final String address;
  final String pincode;
  final String about;
  final String website;
  final String? companyUrl;
  final String? companyImageUrl;
  final String? stallNo;
  final String? hallNo;
  final String path;
  final String filename;

  Company({
    required this.id,
    required this.name,
    required this.email,
    required this.nature,
    required this.phoneNumber,
    required this.address,
    required this.pincode,
    required this.about,
    required this.website,
    this.companyUrl,
    this.companyImageUrl,
    this.stallNo,
    this.hallNo,
    required this.path,
    required this.filename,
  });

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json["_id"] ?? "",
      name: json["company_name"] ?? "",
      email: json["company_email"] ?? "",
      nature: json["company_nature"] ?? "",
      phoneNumber: json["company_phone_number"]?.toString() ?? "",
      address: json["company_address"] ?? "",
      pincode: json["pincode"]?.toString() ?? "",
      about: json["about_company"] ?? "",
      website: json["company_website"] ?? "",
      companyUrl: json['company_url'],
      companyImageUrl: json['company_image_url'],
      stallNo: json['stall_no'],
      hallNo: json['hall_no'],
      path: json["path"] ?? "",
      filename: json["filename"] ?? "",
    );
  }
}
