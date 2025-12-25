import 'package:flutter/foundation.dart';
import '../models/cart_model.dart';
import '../services/api/cart_service.dart';
import '../core/network/api_exception.dart';

/// Cart Provider
/// Manages shopping cart state
class CartProvider with ChangeNotifier {
  final CartService _cartService = CartService();
  
  CartModel? _cart;
  bool _isLoading = false;
  String? _error;
  
  // Getters
  CartModel? get cart => _cart;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get itemCount => _cart?.itemCount ?? 0;
  double get totalAmount => _cart?.totalAmountValue ?? 0.0;
  
  /// Load cart
  Future<void> loadCart() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _cart = await _cartService.getCart();
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  /// Add item to cart
  Future<bool> addToCart({
    required String productId,
    required int quantity,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _cart = await _cartService.addToCart(
        productId: productId,
        quantity: quantity,
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
  
  /// Update cart item quantity
  Future<bool> updateQuantity({
    required String itemId,
    required int quantity,
  }) async {
    try {
      _cart = await _cartService.updateCartItem(
        itemId: itemId,
        quantity: quantity,
      );
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    }
  }
  
  /// Remove item from cart
  Future<bool> removeItem(String itemId) async {
    try {
      await _cartService.removeCartItem(itemId);
      await loadCart(); // Reload cart
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    }
  }
  
  /// Clear cart
  Future<bool> clearCart() async {
    try {
      await _cartService.clearCart();
      _cart = null;
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
      return false;
    }
  }
  
  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
