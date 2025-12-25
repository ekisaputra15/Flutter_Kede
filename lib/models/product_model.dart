import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';
import '../core/config/api_config.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  final String id;
  @JsonKey(name: 'category_id')
  final String categoryId;
  final String name;
  final String? description;
  final String price;
  @JsonKey(name: 'discount_price')
  final String? discountPrice;
  final String unit;
  final int stock;
  final List<String> images;
  @JsonKey(name: 'is_available')
  final bool isAvailable;
  final String? rating;
  @JsonKey(name: 'review_count')
  final int? reviewCount;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final CategoryModel? category;
  
  ProductModel({
    required this.id,
    required this.categoryId,
    required this.name,
    this.description,
    required this.price,
    this.discountPrice,
    required this.unit,
    required this.stock,
    required this.images,
    required this.isAvailable,
    this.rating,
    this.reviewCount,
    this.createdAt,
    this.updatedAt,
    this.category,
  });
  
  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
  
  // Helper methods
  double get priceValue => double.tryParse(price) ?? 0.0;
  double get discountPriceValue => double.tryParse(discountPrice ?? price) ?? 0.0;
  double get ratingValue => double.tryParse(rating ?? '0') ?? 0.0;
  
  bool get hasDiscount => discountPrice != null && discountPrice!.isNotEmpty;
  
  double get discountPercentage {
    if (!hasDiscount) return 0.0;
    final original = priceValue;
    final discounted = discountPriceValue;
    if (original == 0) return 0.0;
    return ((original - discounted) / original * 100);
  }
  
  String get primaryImage {
    if (images.isEmpty) return '';
    final image = images.first;
    
    if (image.startsWith('http')) {
      return image;
    }
    
    return '${ApiConfig.storageUrl}/$image';
  }
}
