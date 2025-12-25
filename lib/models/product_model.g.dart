// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
      id: json['id'] as String,
      categoryId: json['category_id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      price: json['price'] as String,
      discountPrice: json['discount_price'] as String?,
      unit: json['unit'] as String,
      stock: (json['stock'] as num).toInt(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      isAvailable: json['is_available'] as bool,
      rating: json['rating'] as String?,
      reviewCount: (json['review_count'] as num?)?.toInt(),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category_id': instance.categoryId,
      'name': instance.name,
      'description': instance.description,
      'price': instance.price,
      'discount_price': instance.discountPrice,
      'unit': instance.unit,
      'stock': instance.stock,
      'images': instance.images,
      'is_available': instance.isAvailable,
      'rating': instance.rating,
      'review_count': instance.reviewCount,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'category': instance.category,
    };
