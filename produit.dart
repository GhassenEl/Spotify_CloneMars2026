class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final String category; // 'food', 'toy', 'accessory', 'medicine', etc.
  final String animalType; // 'dog', 'cat', 'bird', 'fish', etc.
  final List<String> images;
  final int stockQuantity;
  final String brand;
  final double rating;
  final int reviewCount;
  final Map<String, String> specifications;
  final bool isAvailable;
  final DateTime createdAt;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.category,
    required this.animalType,
    required this.images,
    required this.stockQuantity,
    required this.brand,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.specifications = const {},
    this.isAvailable = true,
    required this.createdAt,
  });

  // Convertir en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountPrice': discountPrice,
      'category': category,
      'animalType': animalType,
      'images': images,
      'stockQuantity': stockQuantity,
      'brand': brand,
      'rating': rating,
      'reviewCount': reviewCount,
      'specifications': specifications,
      'isAvailable': isAvailable,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Créer depuis JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: json['price'].toDouble(),
      discountPrice: json['discountPrice']?.toDouble(),
      category: json['category'],
      animalType: json['animalType'],
      images: List<String>.from(json['images']),
      stockQuantity: json['stockQuantity'],
      brand: json['brand'],
      rating: json['rating']?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] ?? 0,
      specifications: Map<String, String>.from(json['specifications'] ?? {}),
      isAvailable: json['isAvailable'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}