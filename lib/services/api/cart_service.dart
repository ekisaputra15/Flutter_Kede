import '../../core/network/dio_client.dart';
import '../../models/cart_model.dart';

class CartService {
  final DioClient _dioClient = DioClient();
  
  /// Get user's cart
  Future<CartModel> getCart() async {
    final response = await _dioClient.get('/cart');
    return CartModel.fromJson(response.data['data']);
  }
  
  /// Add item to cart
  Future<CartModel> addToCart({
    required String productId,
    required int quantity,
  }) async {
    final response = await _dioClient.post(
      '/cart/items',
      data: {
        'product_id': productId,
        'quantity': quantity,
      },
    );
    
    return CartModel.fromJson(response.data['data']);
  }
  
  /// Update cart item quantity
  Future<CartModel> updateCartItem({
    required String itemId,
    required int quantity,
  }) async {
    final response = await _dioClient.put(
      '/cart/items/$itemId',
      data: {'quantity': quantity},
    );
    
    return CartModel.fromJson(response.data['data']);
  }
  
  /// Remove item from cart
  Future<void> removeCartItem(String itemId) async {
    await _dioClient.delete('/cart/items/$itemId');
  }
  
  /// Clear entire cart
  Future<void> clearCart() async {
    await _dioClient.delete('/cart');
  }
}
