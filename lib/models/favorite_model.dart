import 'package:json_annotation/json_annotation.dart';
import 'product_model.dart';

part 'favorite_model.g.dart';

@JsonSerializable()
class FavoriteModel {
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  @JsonKey(name: 'product_id')
  final String productId;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final ProductModel? product;
  
  FavoriteModel({
    required this.id,
    required this.userId,
    required this.productId,
    this.createdAt,
    this.product,
  });
  
  factory FavoriteModel.fromJson(Map<String, dynamic> json) =>
      _$FavoriteModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$FavoriteModelToJson(this);
}
