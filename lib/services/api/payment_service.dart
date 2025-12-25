import '../../core/network/dio_client.dart';
import '../../models/payment_model.dart';

class PaymentService {
  final DioClient _dioClient = DioClient();
  
  /// Process payment
  Future<PaymentModel> processPayment({
    required String orderId,
    required String paymentMethod,
    Map<String, dynamic>? gatewayResponse,
  }) async {
    final response = await _dioClient.post(
      '/payments/process',
      data: {
        'order_id': orderId,
        'payment_method': paymentMethod,
        if (gatewayResponse != null) 
          'payment_gateway_response': gatewayResponse,
      },
    );
    
    return PaymentModel.fromJson(response.data['data']);
  }
  
  /// Check payment status
  Future<PaymentModel> checkPaymentStatus(String paymentId) async {
    final response = await _dioClient.get('/payments/$paymentId/status');
    return PaymentModel.fromJson(response.data['data']);
  }
}
