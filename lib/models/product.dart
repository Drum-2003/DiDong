class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String thumbnail;
  final List<String> images;
  final String warrantyInformation;
  final String shippingInformation;
  final String availabilityStatus;
  final String returnPolicy;
  final List<ProductReview> reviews;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
    required this.images,
    this.warrantyInformation = 'Bảo hành 1 năm',
    this.shippingInformation = 'Giao hàng tiêu chuẩn',
    this.availabilityStatus = 'Còn hàng',
    this.returnPolicy = 'Đổi trả trong 30 ngày',
    this.reviews = const [],
  });

  double get originalPrice {
    if (discountPercentage <= 0) return price;
    return price / (1 - (discountPercentage / 100));
  }

  String get formattedPrice => '\$${price.toStringAsFixed(2)}';
  String get formattedOriginalPrice => '\$${originalPrice.toStringAsFixed(2)}';
  String get formattedDiscount => '-${discountPercentage.toStringAsFixed(0)}%';

  factory Product.fromJson(Map<String, dynamic> json) {
    var rawImages = json['images'];
    List<String> imageList = [];
    if (rawImages is List) {
      imageList = rawImages.map((e) => e.toString()).toList();
    }
    if (imageList.isEmpty && json['thumbnail'] != null) {
      imageList = [json['thumbnail'].toString()];
    }

    var rawReviews = json['reviews'];
    List<ProductReview> reviewList = [];
    if (rawReviews is List) {
      reviewList = rawReviews
          .whereType<Map<String, dynamic>>()
          .map((e) => ProductReview.fromJson(e))
          .toList();
    }

    return Product(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      price: (json['price'] is num) ? (json['price'] as num).toDouble() : 0.0,
      discountPercentage: (json['discountPercentage'] is num)
          ? (json['discountPercentage'] as num).toDouble()
          : 0.0,
      rating: (json['rating'] is num) ? (json['rating'] as num).toDouble() : 0.0,
      stock: json['stock'] is int ? json['stock'] : int.tryParse(json['stock'].toString()) ?? 0,
      brand: json['brand']?.toString() ?? 'Thương hiệu',
      thumbnail: json['thumbnail']?.toString() ?? (imageList.isNotEmpty ? imageList.first : ''),
      images: imageList,
      warrantyInformation: json['warrantyInformation']?.toString() ?? 'Bảo hành chính hãng',
      shippingInformation: json['shippingInformation']?.toString() ?? 'Giao nhanh toàn quốc',
      availabilityStatus: json['availabilityStatus']?.toString() ?? 'Còn hàng',
      returnPolicy: json['returnPolicy']?.toString() ?? 'Đổi trả miễn phí 30 ngày',
      reviews: reviewList,
    );
  }
}

class ProductReview {
  final int rating;
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;

  ProductReview({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory ProductReview.fromJson(Map<String, dynamic> json) {
    return ProductReview(
      rating: json['rating'] is int ? json['rating'] : int.tryParse(json['rating'].toString()) ?? 5,
      comment: json['comment']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      reviewerName: json['reviewerName']?.toString() ?? 'Người dùng',
      reviewerEmail: json['reviewerEmail']?.toString() ?? '',
    );
  }
}
