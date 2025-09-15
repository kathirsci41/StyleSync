class Product {
  final String id;
  final String title;
  final String name; // Added for compatibility
  final String brand; // Added for compatibility
  final double price;
  final double? originalPrice;
  final String platform;
  final double rating;
  final int reviews;
  final int reviewCount; // Added for compatibility
  final String image;
  final List<String> images; // Added for compatibility
  final String platformLogo;
  final List<String> sizes;
  final List<String> colors;
  final String description;
  final int? aiMatch;

  Product({
    required this.id,
    required this.title,
    String? name,
    String? brand,
    required this.price,
    this.originalPrice,
    required this.platform,
    required this.rating,
    required this.reviews,
    int? reviewCount,
    required this.image,
    List<String>? images,
    required this.platformLogo,
    required this.sizes,
    required this.colors,
    required this.description,
    this.aiMatch,
  })  : name = name ?? title,
        brand = brand ?? platform,
        reviewCount = reviewCount ?? reviews,
        images = images ?? [image];

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      name: json['name'] ?? json['title'],
      brand: json['brand'] ?? json['platform'],
      price: json['price'].toDouble(),
      originalPrice: json['originalPrice']?.toDouble(),
      platform: json['platform'],
      rating: json['rating'].toDouble(),
      reviews: json['reviews'],
      reviewCount: json['reviewCount'] ?? json['reviews'],
      image: json['image'],
      images: json['images'] != null
          ? List<String>.from(json['images'])
          : [json['image']],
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
      'name': name,
      'brand': brand,
      'price': price,
      'originalPrice': originalPrice,
      'platform': platform,
      'rating': rating,
      'reviews': reviews,
      'reviewCount': reviewCount,
      'image': image,
      'images': images,
      'platformLogo': platformLogo,
      'sizes': sizes,
      'colors': colors,
      'description': description,
      'aiMatch': aiMatch,
    };
  }
}