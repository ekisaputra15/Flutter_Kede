# API Integration Guide

## 📚 Overview

This Flutter project includes a complete API integration layer for a grocery mobile app backend. The API layer is organized following clean architecture principles with separation of concerns.

## 🏗️ Architecture

```
lib/
├── core/
│   ├── config/
│   │   └── api_config.dart          # API configuration
│   └── network/
│       ├── dio_client.dart          # Dio HTTP client
│       └── api_exception.dart       # Exception handling
├── models/
│   ├── user_model.dart              # User & Auth models
│   ├── category_model.dart          # Category models
│   ├── product_model.dart           # Product models
│   ├── cart_model.dart              # Cart models
│   ├── address_model.dart           # Address models
│   ├── order_model.dart             # Order models
│   ├── review_model.dart            # Review models
│   ├── favorite_model.dart          # Favorite models
│   ├── notification_model.dart      # Notification models
│   ├── banner_model.dart            # Banner models
│   ├── payment_model.dart           # Payment models
│   └── pagination_model.dart        # Pagination models
└── services/
    └── api/
        ├── auth_service.dart        # Authentication
        ├── user_service.dart        # User management
        ├── category_service.dart    # Categories
        ├── product_service.dart     # Products
        ├── cart_service.dart        # Shopping cart
        ├── address_service.dart     # Addresses
        ├── order_service.dart       # Orders
        ├── review_service.dart      # Reviews
        ├── favorite_service.dart    # Favorites/Wishlist
        ├── notification_service.dart # Notifications
        ├── payment_service.dart     # Payments
        ├── banner_service.dart      # Banners
        └── api_services.dart        # Barrel export
```

## 🚀 Getting Started

### 1. Configure API Base URL

Open `lib/core/config/api_config.dart` and update the `baseUrl`:

```dart
// For local development
static const String baseUrl = 'http://localhost:8000/api';

// For Android Emulator
// static const String baseUrl = 'http://10.0.2.2:8000/api';

// For real device (use your machine's IP)
// static const String baseUrl = 'http://192.168.1.xxx:8000/api';
```

### 2. Generate Model Code

Run the following command to generate JSON serialization code:

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. Import Services

Import the services you need in your screens:

```dart
import 'package:uts_kelompok1/services/api/api_services.dart';
```

## 📖 Usage Examples

### Authentication

#### Register
```dart
final authService = AuthService();

try {
  final authResponse = await authService.register(
    name: 'John Doe',
    email: 'john@example.com',
    password: 'password123',
    phone: '08123456789',
  );
  
  print('User: ${authResponse.user.name}');
  print('Token: ${authResponse.accessToken}');
  // Navigate to home screen
} catch (e) {
  print('Error: $e');
}
```

#### Login
```dart
try {
  final authResponse = await authService.login(
    email: 'john@example.com',
    password: 'password123',
  );
  
  // Token is automatically saved
  // Navigate to home screen
} catch (e) {
  print('Error: $e');
}
```

#### Logout
```dart
await authService.logout();
// Navigate to login screen
```

### Products

#### Get Products with Filters
```dart
final productService = ProductService();

try {
  final result = await productService.getProducts(
    page: 1,
    limit: 20,
    sort: 'price_asc',
    minPrice: 10000,
    maxPrice: 100000,
    categoryId: 'category-uuid',
    search: 'samsung',
  );
  
  final products = result['products'] as List<ProductModel>;
  final pagination = result['pagination'] as PaginationModel?;
  
  // Display products
} catch (e) {
  print('Error: $e');
}
```

#### Get Product Detail
```dart
try {
  final product = await productService.getProductDetail('product-uuid');
  
  print('Product: ${product.name}');
  print('Price: ${product.priceValue}');
  print('Has Discount: ${product.hasDiscount}');
  print('Discount: ${product.discountPercentage}%');
} catch (e) {
  print('Error: $e');
}
```

#### Search Products
```dart
try {
  final result = await productService.searchProducts(
    query: 'laptop',
    page: 1,
    limit: 10,
  );
  
  final products = result['products'] as List<ProductModel>;
} catch (e) {
  print('Error: $e');
}
```

### Shopping Cart

#### Get Cart
```dart
final cartService = CartService();

try {
  final cart = await cartService.getCart();
  
  print('Total: ${cart.totalAmountValue}');
  print('Items: ${cart.itemCount}');
  
  for (var item in cart.items) {
    print('${item.product?.name} x${item.quantity}');
  }
} catch (e) {
  print('Error: $e');
}
```

#### Add to Cart
```dart
try {
  final cart = await cartService.addToCart(
    productId: 'product-uuid',
    quantity: 2,
  );
  
  print('Cart updated: ${cart.itemCount} items');
} catch (e) {
  print('Error: $e');
}
```

#### Update Cart Item
```dart
try {
  await cartService.updateCartItem(
    itemId: 'cart-item-uuid',
    quantity: 5,
  );
} catch (e) {
  print('Error: $e');
}
```

### Orders

#### Create Order (Checkout)
```dart
final orderService = OrderService();

try {
  final order = await orderService.createOrder(
    addressId: 'address-uuid',
    paymentMethod: 'Bank Transfer',
    deliveryFee: 15000,
    discount: 0,
  );
  
  print('Order Number: ${order.orderNumber}');
  print('Total: ${order.totalAmountValue}');
  
  // Clear cart after successful order
  await cartService.clearCart();
  
  // Navigate to order success screen
} catch (e) {
  print('Error: $e');
}
```

#### Get Order History
```dart
try {
  final result = await orderService.getOrders(
    page: 1,
    limit: 10,
    status: 'delivered',
  );
  
  final orders = result['orders'] as List<OrderModel>;
  final pagination = result['pagination'] as PaginationModel?;
} catch (e) {
  print('Error: $e');
}
```

#### Track Order
```dart
try {
  final tracking = await orderService.trackOrder('order-uuid');
  
  print('Current Status: ${tracking.currentStatus}');
  
  for (var history in tracking.trackingHistory) {
    print('${history.status}: ${history.description}');
  }
} catch (e) {
  print('Error: $e');
}
```

### Reviews

#### Create Review with Images
```dart
import 'package:image_picker/image_picker.dart';

final reviewService = ReviewService();
final picker = ImagePicker();

try {
  // Pick images
  final images = await picker.pickMultiImage();
  
  final review = await reviewService.createReview(
    orderId: 'order-uuid',
    productId: 'product-uuid',
    rating: 5,
    comment: 'Great product!',
    images: images,
  );
  
  print('Review created');
} catch (e) {
  print('Error: $e');
}
```

### Favorites

#### Toggle Favorite
```dart
final favoriteService = FavoriteService();

try {
  final isFavorite = await favoriteService.toggleFavorite('product-uuid');
  
  if (isFavorite) {
    print('Added to favorites');
  } else {
    print('Removed from favorites');
  }
} catch (e) {
  print('Error: $e');
}
```

### User Profile

#### Update Profile
```dart
final userService = UserService();

try {
  final user = await userService.updateProfile(
    name: 'John Updated',
    phone: '08199999999',
  );
  
  print('Profile updated');
} catch (e) {
  print('Error: $e');
}
```

#### Upload Profile Image
```dart
final picker = ImagePicker();

try {
  final image = await picker.pickImage(source: ImageSource.gallery);
  
  if (image != null) {
    final imageUrl = await userService.uploadProfileImage(image);
    print('Image uploaded: $imageUrl');
  }
} catch (e) {
  print('Error: $e');
}
```

## 🔐 Error Handling

All API calls throw `ApiException` on error. Handle them appropriately:

```dart
import 'package:uts_kelompok1/core/network/api_exception.dart';

try {
  final products = await productService.getProducts();
} on ApiException catch (e) {
  // Handle API errors
  print('Error: ${e.message}');
  print('Status Code: ${e.statusCode}');
  
  // For validation errors (422)
  if (e.statusCode == 422) {
    final errors = e.validationErrors;
    print('Validation errors: $errors');
  }
} catch (e) {
  // Handle other errors
  print('Unexpected error: $e');
}
```

## 🎯 Best Practices

1. **Use try-catch blocks**: Always wrap API calls in try-catch
2. **Show loading indicators**: Display loading state during API calls
3. **Handle errors gracefully**: Show user-friendly error messages
4. **Check authentication**: Redirect to login on 401 errors
5. **Implement pagination**: Load data in chunks for better performance
6. **Cache when appropriate**: Use local storage for frequently accessed data
7. **Debounce search**: Avoid excessive API calls during search

## 📱 Provider Integration Example

Here's how to integrate with Provider for state management:

```dart
import 'package:flutter/material.dart';
import 'package:uts_kelompok1/services/api/api_services.dart';
import 'package:uts_kelompok1/models/product_model.dart';
import 'package:uts_kelompok1/core/network/api_exception.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  
  List<ProductModel> _products = [];
  bool _isLoading = false;
  String? _error;
  
  List<ProductModel> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final result = await _productService.getProducts(limit: 20);
      _products = result['products'] as List<ProductModel>;
    } on ApiException catch (e) {
      _error = e.message;
    } catch (e) {
      _error = 'An error occurred';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

## 📝 Notes

- **Token Management**: Tokens are automatically handled by the DioClient
- **Auto-refresh**: Implement token refresh logic in the interceptor if needed
- **Multipart Uploads**: Use `uploadFile` method for image uploads
- **Pagination**: Most list endpoints support pagination parameters
- **Date Formats**: All dates are in ISO 8601 format
- **Decimal Values**: Use helper methods like `priceValue` to convert strings to doubles

## 🐛 Troubleshooting

### Connection Refused
- Check if the backend server is running
- Verify the `baseUrl` in `api_config.dart`
- For Android emulator, use `10.0.2.2` instead of `localhost`

### 401 Unauthorized
- Token may be expired
- Implement token refresh
- Redirect to login screen

### JSON Serialization Errors
- Run `build_runner` to generate model code
- Check if the API response structure matches the model

## 📚 Additional Resources

- [Dio Documentation](https://pub.dev/packages/dio)
- [json_serializable Guide](https://pub.dev/packages/json_serializable)
- [Provider Documentation](https://pub.dev/packages/provider)

---

**Need Help?** Check the API documentation or contact the backend team.
