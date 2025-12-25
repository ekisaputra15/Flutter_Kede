import 'package:json_annotation/json_annotation.dart';

part 'payment_model.g.dart';

@JsonSerializable()
class PaymentModel {
  final String id;
  @JsonKey(name: 'order_id')
  final String orderId;
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  final String amount;
  final String status;
  @JsonKey(name: 'payment_date')
  final String? paymentDate;
  
  PaymentModel({
    required this.id,
    required this.orderId,
    required this.paymentMethod,
    required this.amount,
    required this.status,
    this.paymentDate,
  });
  
  factory PaymentModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$PaymentModelToJson(this);
  
  double get amountValue => double.tryParse(amount) ?? 0.0;
  
  bool get isCompleted => status.toLowerCase() == 'completed';
  bool get isPending => status.toLowerCase() == 'pending';
  bool get isFailed => status.toLowerCase() == 'failed';
}
