import 'package:json_annotation/json_annotation.dart';

part 'banner_model.g.dart';

@JsonSerializable()
class BannerModel {
  final String id;
  final String title;
  final String image;
  final String? link;
  @JsonKey(name: 'is_active')
  final bool isActive;
  final int order;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  
  BannerModel({
    required this.id,
    required this.title,
    required this.image,
    this.link,
    required this.isActive,
    required this.order,
    this.createdAt,
  });
  
  factory BannerModel.fromJson(Map<String, dynamic> json) =>
      _$BannerModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$BannerModelToJson(this);
}
