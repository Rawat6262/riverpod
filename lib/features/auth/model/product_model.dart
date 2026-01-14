class Product {
  final String id;
  final String name;
  final String category;
  final String details;
  final double price;
  final String path;
  final String filename;
  final String? productUrl;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.details,
    required this.price,
    required this.path,
    required this.filename,
    required this.productUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    print("🧠 Product JSON: $json");

    return Product(
      id: json["_id"] ?? "",
      name: json["product_name"] ?? "",
      category: json["category"] ?? "",
      details: json["details"] ?? "",
      price: (json["price"] ?? 0).toDouble(),
      path: json["path"] ?? "",
      filename: json["filename"] ?? "",
      productUrl: json['product_url'],
    );
  }
}
