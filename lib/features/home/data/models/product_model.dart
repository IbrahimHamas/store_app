class ProductModel {
  final int id;
  final String title;
  final String desc;
  final String imageUrl;
  final double price;

  ProductModel({
    required this.id,
    required this.title,
    required this.desc,
    required this.imageUrl,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "No title",
      desc: json["description"] ?? "No description",
      imageUrl: json["thumbnail"],
      price: json["price"] ?? 0,
    );
  }
}
