import '../../core/network/dio_client.dart';
import '../../models/order_model.dart';
import '../../models/pagination_model.dart';

class OrderService {
  final DioClient _dioClient = DioClient();
  
  /// Get order history
  Future<Map<String, dynamic>> getOrders({
    int page = 1,
    int limit = 10,
    String? status,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    final response = await _dioClient.get(
      '/orders',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (status != null) 'status': status,
        if (startDate != null) 
          'startDate': startDate.toIso8601String().split('T')[0],
        if (endDate != null) 
          'endDate': endDate.toIso8601String().split('T')[0],
      },
    );
    
    final List<dynamic> data = response.data['data'];
    final orders = data.map((json) => OrderModel.fromJson(json)).toList();
    
    final pagination = response.data['pagination'] != null
        ? PaginationModel.fromJson(response.data['pagination'])
        : null;
    
    return {
      'orders': orders,
      'pagination': pagination,
    };
  }
  
  /// Get order detail by ID
  Future<OrderModel> getOrderDetail(String orderId) async {
    final response = await _dioClient.get('/orders/$orderId');
    return OrderModel.fromJson(response.data['data']);
  }
  
  /// Create new order (checkout)
  Future<OrderModel> createOrder({
    required String addressId,
    required String paymentMethod,
    required double deliveryFee,
    double discount = 0,
  }) async {
    final response = await _dioClient.post(
      '/orders',
      data: {
        'address_id': addressId,
        'payment_method': paymentMethod,
        'delivery_fee': deliveryFee,
        'discount': discount,
      },
    );
    
    return OrderModel.fromJson(response.data['data']);
  }
  
  /// Cancel order
  Future<OrderModel> cancelOrder(String orderId) async {
    final response = await _dioClient.put('/orders/$orderId/cancel');
    return OrderModel.fromJson(response.data['data']);
  }
  
  /// Track order
  Future<OrderTrackingModel> trackOrder(String orderId) async {
    final response = await _dioClient.get('/orders/$orderId/track');
    return OrderTrackingModel.fromJson(response.data['data']);
  }
}
