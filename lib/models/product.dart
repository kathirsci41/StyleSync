class Product {
  final String id;
  final String title;
  final double price;
  final double? originalPrice;
  final String platform;
  final double rating;
  final int reviews;
  final String image;
  final String platformLogo;
  final List<String> sizes;
  final List<String> colors;
  final String description;
  final int? aiMatch;

  Product({
    required this.id,
    required this.title,
    required this.price,
    this.originalPrice,
    required this.platform,
    required this.rating,
    required this.reviews,
    required this.image,
    required this.platformLogo,
    required this.sizes,
    required this.colors,
    required this.description,
    this.aiMatch,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: json['price'].toDouble(),
      originalPrice: json['originalPrice']?.toDouble(),
      platform: json['platform'],
      rating: json['rating'].toDouble(),
      reviews: json['reviews'],
      image: json['image'],
      platformLogo: json['platformLogo'],
      sizes: List<String>.from(json['sizes']),
      colors: List<String>.from(json['colors']),
      description: json['description'],
      aiMatch: json['aiMatch'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'price': price,
      'originalPrice': originalPrice,
      'platform': platform,
      'rating': rating,
      'reviews': reviews,
      'image': image,
      'platformLogo': platformLogo,
      'sizes': sizes,
      'colors': colors,
      'description': description,
      'aiMatch': aiMatch,
    };
  }
}