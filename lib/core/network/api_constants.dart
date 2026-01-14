class ApiConstants {
  // static const String baseUrl = "http://localhost:8000";

  // Use the correct host for your environment:
  // - Android emulator: 10.0.2.2
  // - iOS simulator: localhost
  // - Real device: use your machine local IP (e.g. 192.168.1.69)
 // static const String host = "http://10.0.2.2:8000";


  static const String host = "https://onexhib-backend.vercel.app";

  // API base
  static const String baseApi = "$host"; // e.g. http://10.0.2.2:8000
  static const String exhibitionsEndpoint = "$baseApi/api/admin/exhibition";

  static const String exhibitiondetail = "$baseApi/api/findexhibition";
  static const String companylist = "$baseApi/api/company/";

  static const String companydetail = "$baseApi/api/company/addproduct/";
  static const String productlist = "$baseApi/api/product/";
  static const String productdetail = "$baseApi/api/product/detail/";

  // Endpoints
  static const String signUp = "/app/signup";
  // static const String verifyOtp = "/app/otp";
  static const String verifyOtp = "$baseApi/app/otp";
  static const String login = "/app/login";

  // If images are served from root, you can construct media URLs by prefixing host:
  static String mediaUrl(String path) {
    if (path == null) return "";
    // Convert Windows backslashes to forward slashes and remove leading slashes
    final cleaned = path.replaceAll(r"\", "/").replaceAll("//", "/");
    return "$host/$cleaned";
  }
}





// class ApiConstants {
//   // 🌐 Use correct host per environment
//   // Android Emulator → 10.0.2.2
//   // iOS Simulator → localhost
//   // Real Device → your computer’s local IP (e.g. 192.168.1.69)
//   static const String host = "http://10.0.2.2:8000";
//
//   // API Base URL
//   static const String baseApi = "$host/api";
//
//   // Endpoints
//   static const String exhibitionsEndpoint = "$baseApi/admin/exhibition";
//   static const String signUp = "$baseApi/app/signup";
//   static const String verifyOtp = "$baseApi/app/otp";
//   static const String login = "$baseApi/app/login";
//
//   // Helper for image or file URLs
//   static String mediaUrl(String path) {
//     if (path.isEmpty) return "";
//     // Normalize Windows-style paths
//     final cleaned = path.replaceAll("\\", "/").replaceAll("//", "/");
//     return "$host/$cleaned";
//   }
// }
