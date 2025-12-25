import 'package:json_annotation/json_annotation.dart';
import 'address_model.dart';

part 'order_model.g.dart';

@JsonSerializable()
class OrderItemModel {
  final String id;
  @JsonKey(name: 'product_id')
  final String productId;
  @JsonKey(name: 'product_name')
  final String productName;
  final int quantity;
  final String price;
  final String subtotal;
  
  OrderItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.subtotal,
  });
  
  factory OrderItemModel.fromJson(Map<String, dynamic> json) =>
      _$OrderItemModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$OrderItemModelToJson(this);
  
  double get priceValue => double.tryParse(price) ?? 0.0;
  double get subtotalValue => double.tryParse(subtotal) ?? 0.0;
}

@JsonSerializable()
class OrderModel {
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  @JsonKey(name: 'order_number')
  final String orderNumber;
  @JsonKey(name: 'address_id')
  final String addressId;
  final String subtotal;
  @JsonKey(name: 'delivery_fee')
  final String deliveryFee;
  final String discount;
  @JsonKey(name: 'total_amount')
  final String totalAmount;
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @JsonKey(name: 'payment_status')
  final String paymentStatus;
  @JsonKey(name: 'order_status')
  final String orderStatus;
  final String? notes;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  final AddressModel? address;
  final List<OrderItemModel>? items;
  
  OrderModel({
    required this.id,
    required this.userId,
    required this.orderNumber,
    required this.addressId,
    required this.subtotal,
    required this.deliveryFee,
    required this.discount,
    required this.totalAmount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    this.notes,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.items,
  });
  
  factory OrderModel.fromJson(Map<String, dynamic> json) =>
      _$OrderModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
  
  double get subtotalValue => double.tryParse(subtotal) ?? 0.0;
  double get deliveryFeeValue => double.tryParse(deliveryFee) ?? 0.0;
  double get discountValue => double.tryParse(discount) ?? 0.0;
  double get totalAmountValue => double.tryParse(totalAmount) ?? 0.0;
  
  bool get isPending => orderStatus.toLowerCase() == 'pending';
  bool get isProcessing => orderStatus.toLowerCase() == 'processing';
  bool get isShipped => orderStatus.toLowerCase() == 'shipped';
  bool get isDelivered => orderStatus.toLowerCase() == 'delivered';
  bool get isCancelled => orderStatus.toLowerCase() == 'cancelled';
  
  bool get isPaid => paymentStatus.toLowerCase() == 'paid';
  bool get isPaymentPending => paymentStatus.toLowerCase() == 'pending';
}

@JsonSerializable()
class TrackingHistoryModel {
  final String status;
  final String description;
  final String timestamp;
  
  TrackingHistoryModel({
    required this.status,
    required this.description,
    required this.timestamp,
  });
  
  factory TrackingHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$TrackingHistoryModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$TrackingHistoryModelToJson(this);
}

@JsonSerializable()
class OrderTrackingModel {
  @JsonKey(name: 'order_id')
  final String orderId;
  @JsonKey(name: 'order_number')
  final String orderNumber;
  @JsonKey(name: 'current_status')
  final String currentStatus;
  @JsonKey(name: 'tracking_history')
  final List<TrackingHistoryModel> trackingHistory;
  
  OrderTrackingModel({
    required this.orderId,
    required this.orderNumber,
    required this.currentStatus,
    required this.trackingHistory,
  });
  
  factory OrderTrackingModel.fromJson(Map<String, dynamic> json) =>
      _$OrderTrackingModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$OrderTrackingModelToJson(this);
}
