// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderItemModel _$OrderItemModelFromJson(Map<String, dynamic> json) =>
    OrderItemModel(
      id: json['id'] as String,
      productId: json['product_id'] as String,
      productName: json['product_name'] as String,
      quantity: (json['quantity'] as num).toInt(),
      price: json['price'] as String,
      subtotal: json['subtotal'] as String,
    );

Map<String, dynamic> _$OrderItemModelToJson(OrderItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'product_id': instance.productId,
      'product_name': instance.productName,
      'quantity': instance.quantity,
      'price': instance.price,
      'subtotal': instance.subtotal,
    };

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      orderNumber: json['order_number'] as String,
      addressId: json['address_id'] as String,
      subtotal: json['subtotal'] as String,
      deliveryFee: json['delivery_fee'] as String,
      discount: json['discount'] as String,
      totalAmount: json['total_amount'] as String,
      paymentMethod: json['payment_method'] as String,
      paymentStatus: json['payment_status'] as String,
      orderStatus: json['order_status'] as String,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
      address: json['address'] == null
          ? null
          : AddressModel.fromJson(json['address'] as Map<String, dynamic>),
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'order_number': instance.orderNumber,
      'address_id': instance.addressId,
      'subtotal': instance.subtotal,
      'delivery_fee': instance.deliveryFee,
      'discount': instance.discount,
      'total_amount': instance.totalAmount,
      'payment_method': instance.paymentMethod,
      'payment_status': instance.paymentStatus,
      'order_status': instance.orderStatus,
      'notes': instance.notes,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'address': instance.address,
      'items': instance.items,
    };

TrackingHistoryModel _$TrackingHistoryModelFromJson(
        Map<String, dynamic> json) =>
    TrackingHistoryModel(
      status: json['status'] as String,
      description: json['description'] as String,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$TrackingHistoryModelToJson(
        TrackingHistoryModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'description': instance.description,
      'timestamp': instance.timestamp,
    };

OrderTrackingModel _$OrderTrackingModelFromJson(Map<String, dynamic> json) =>
    OrderTrackingModel(
      orderId: json['order_id'] as String,
      orderNumber: json['order_number'] as String,
      currentStatus: json['current_status'] as String,
      trackingHistory: (json['tracking_history'] as List<dynamic>)
          .map((e) => TrackingHistoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderTrackingModelToJson(OrderTrackingModel instance) =>
    <String, dynamic>{
      'order_id': instance.orderId,
      'order_number': instance.orderNumber,
      'current_status': instance.currentStatus,
      'tracking_history': instance.trackingHistory,
    };
