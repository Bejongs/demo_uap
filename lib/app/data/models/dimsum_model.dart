class DimsumModel {
  final String id;
  final String name;
  final String description;
  final int price;
  final String imageUrl;
  final String category;
  final bool isBest;

  DimsumModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.isBest,
  });

  factory DimsumModel.fromJson(Map<String, dynamic> json) {
    return DimsumModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'],
      imageUrl: json['image_url'],
      category: json['category'],
      isBest: json['is_best'] ?? false,
    );
  }
}
