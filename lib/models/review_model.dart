import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';

part 'review_model.g.dart';

@JsonSerializable()
class ReviewModel {
  final String id;
  @JsonKey(name: 'product_id')
  final String productId;
  @JsonKey(name: 'user_id')
  final String userId;
  final int rating;
  final String? comment;
  final List<String>? images;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  final UserModel? user;
  
  ReviewModel({
    required this.id,
    required this.productId,
    required this.userId,
    required this.rating,
    this.comment,
    this.images,
    this.createdAt,
    this.user,
  });
  
  factory ReviewModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
