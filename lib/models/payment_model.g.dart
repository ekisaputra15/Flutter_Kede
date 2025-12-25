// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) => PaymentModel(
      id: json['id'] as String,
      orderId: json['order_id'] as String,
      paymentMethod: json['payment_method'] as String,
      amount: json['amount'] as String,
      status: json['status'] as String,
      paymentDate: json['payment_date'] as String?,
    );

Map<String, dynamic> _$PaymentModelToJson(PaymentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'payment_method': instance.paymentMethod,
      'amount': instance.amount,
      'status': instance.status,
      'payment_date': instance.paymentDate,
    };
