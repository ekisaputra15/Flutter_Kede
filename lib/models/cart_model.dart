import 'package:json_annotation/json_annotation.dart';
import 'product_model.dart';

part 'cart_model.g.dart';

@JsonSerializable()
class CartItemModel {
  final String id;
  @JsonKey(name: 'cart_id')
  final String cartId;
  @JsonKey(name: 'product_id')
  final String productId;
  final int quantity;
  final String price;
  final String subtotal;
  final ProductModel? product;
  
  CartItemModel({
    required this.id,
    required this.cartId,
    required this.productId,
    required this.quantity,
    required this.price,
    required this.subtotal,
    this.product,
  });
  
  factory CartItemModel.fromJson(Map<String, dynamic> json) =>
      _$CartItemModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$CartItemModelToJson(this);
  
  double get priceValue => double.tryParse(price) ?? 0.0;
  double get subtotalValue => double.tryParse(subtotal) ?? 0.0;
}

@JsonSerializable()
class CartModel {
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  @JsonKey(name: 'total_amount')
  final String totalAmount;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final List<CartItemModel> items;
  
  CartModel({
    required this.id,
    required this.userId,
    required this.totalAmount,
    this.updatedAt,
    required this.items,
  });
  
  factory CartModel.fromJson(Map<String, dynamic> json) =>
      _$CartModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$CartModelToJson(this);
  
  double get totalAmountValue => double.tryParse(totalAmount) ?? 0.0;
  int get itemCount => items.length;
  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);
}
