import 'package:json_annotation/json_annotation.dart';

part 'pagination_model.g.dart';

@JsonSerializable()
class PaginationModel {
  final int page;
  final int limit;
  final int total;
  @JsonKey(name: 'totalPages')
  final int totalPages;
  
  PaginationModel({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });
  
  factory PaginationModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$PaginationModelToJson(this);
  
  bool get hasNextPage => page < totalPages;
  bool get hasPreviousPage => page > 1;
}
