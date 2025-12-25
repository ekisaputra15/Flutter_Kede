import 'package:json_annotation/json_annotation.dart';

part 'address_model.g.dart';

@JsonSerializable()
class AddressModel {
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  final String label;
  @JsonKey(name: 'recipient_name')
  final String recipientName;
  final String phone;
  @JsonKey(name: 'full_address')
  final String fullAddress;
  final String city;
  final String province;
  @JsonKey(name: 'postal_code')
  final String postalCode;
  final String? latitude;
  final String? longitude;
  @JsonKey(name: 'is_default')
  final bool isDefault;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  
  AddressModel({
    required this.id,
    required this.userId,
    required this.label,
    required this.recipientName,
    required this.phone,
    required this.fullAddress,
    required this.city,
    required this.province,
    required this.postalCode,
    this.latitude,
    this.longitude,
    required this.isDefault,
    this.createdAt,
  });
  
  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$AddressModelToJson(this);
  
  String get fullAddressWithCity => '$fullAddress, $city, $province $postalCode';
}
