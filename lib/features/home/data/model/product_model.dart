class ProductModel {
  final String title;
  final String description;
  final String price;
  final String image;

  ProductModel({
    required this.title,
    required this.description,
    required this.price,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: json['price']?.toString() ?? '',
      image: json['image'] ?? '',
    );
  }

  
}
