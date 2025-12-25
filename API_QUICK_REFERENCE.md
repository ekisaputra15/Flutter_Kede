# 📋 API Quick Reference Card

## 🔧 Setup (One-time)

### 1. Update Base URL
```dart
// lib/core/config/api_config.dart
static const String baseUrl = 'http://YOUR_IP:8000/api';
```

### 2. Import Services
```dart
import 'package:uts_kelompok1/services/api/api_services.dart';
import 'package:uts_kelompok1/models/[model_name].dart';
```

---

## 🔐 Authentication

### Register
```dart
final authService = AuthService();
await authService.register(
  name: 'John Doe',
  email: 'john@example.com',
  password: 'password123',
  phone: '08123456789',
);
```

### Login
```dart
await authService.login(
  email: 'john@example.com',
  password: 'password123',
);
```

### Logout
```dart
await authService.logout();
```

### Check Login Status
```dart
final isLoggedIn = await authService.isLoggedIn();
```

---

## 🛍️ Products

### Get Products
```dart
final productService = ProductService();
final result = await productService.getProducts(
  page: 1,
  limit: 20,
  sort: 'newest', // newest, price_asc, price_desc, popular
  minPrice: 10000,
  maxPrice: 100000,
  categoryId: 'uuid',
  search: 'keyword',
);
final products = result['products'] as List<ProductModel>;
final pagination = result['pagination'] as PaginationModel?;
```

### Get Product Detail
```dart
final product = await productService.getProductDetail('product-uuid');
```

### Search
```dart
final result = await productService.searchProducts(query: 'laptop');
```

### Popular Products
```dart
final products = await productService.getPopularProducts();
```

### Deals
```dart
final products = await productService.getDeals();
```

---

## 📂 Categories

```dart
final categoryService = CategoryService();

// All categories
final categories = await categoryService.getCategories();

// Single category
final category = await categoryService.getCategoryById('uuid');

// Products by category
final result = await categoryService.getCategoryProducts('uuid');
```

---

## 🛒 Cart

```dart
final cartService = CartService();

// Get cart
final cart = await cartService.getCart();
print('Total: ${cart.totalAmountValue}');

// Add to cart
await cartService.addToCart(
  productId: 'product-uuid',
  quantity: 2,
);

// Update quantity
await cartService.updateCartItem(
  itemId: 'item-uuid',
  quantity: 5,
);

// Remove item
await cartService.removeCartItem('item-uuid');

// Clear cart
await cartService.clearCart();
```

---

## 📍 Addresses

```dart
final addressService = AddressService();

// Get all addresses
final addresses = await addressService.getAddresses();

// Create address
await addressService.createAddress(
  label: 'Home',
  recipientName: 'John Doe',
  phone: '08123456789',
  fullAddress: 'Jl. Sudirman No. 123',
  city: 'Jakarta',
  province: 'DKI Jakarta',
  postalCode: '12190',
  isDefault: true,
);

// Update address
await addressService.updateAddress('uuid', {
  'label': 'Office',
  'phone': '08199999999',
});

// Set default
await addressService.setDefaultAddress('uuid');

// Delete
await addressService.deleteAddress('uuid');
```

---

## 📦 Orders

```dart
final orderService = OrderService();

// Get orders
final result = await orderService.getOrders(
  page: 1,
  limit: 10,
  status: 'delivered', // pending, processing, shipped, delivered, cancelled
);

// Get order detail
final order = await orderService.getOrderDetail('order-uuid');

// Create order (checkout)
final order = await orderService.createOrder(
  addressId: 'address-uuid',
  paymentMethod: 'Bank Transfer',
  deliveryFee: 15000,
  discount: 0,
);

// Cancel order
await orderService.cancelOrder('order-uuid');

// Track order
final tracking = await orderService.trackOrder('order-uuid');
print('Status: ${tracking.currentStatus}');
```

---

## ⭐ Reviews

```dart
final reviewService = ReviewService();

// Get product reviews
final result = await reviewService.getProductReviews('product-uuid');

// Create review
final review = await reviewService.createReview(
  orderId: 'order-uuid',
  productId: 'product-uuid',
  rating: 5,
  comment: 'Great!',
  images: [image1, image2], // List<XFile>?
);

// Delete
await reviewService.deleteReview('review-uuid');
```

---

## ❤️ Favorites

```dart
final favoriteService = FavoriteService();

// Get favorites
final result = await favoriteService.getFavorites();

// Add to favorites
await favoriteService.addToFavorites('product-uuid');

// Remove
await favoriteService.removeFromFavorites('product-uuid');

// Toggle
final isFavorite = await favoriteService.toggleFavorite('product-uuid');
```

---

## 🔔 Notifications

```dart
final notificationService = NotificationService();

// Get notifications
final result = await notificationService.getNotifications();

// Mark as read
await notificationService.markAsRead('notif-uuid');

// Mark all as read
await notificationService.markAllAsRead();

// Delete
await notificationService.deleteNotification('notif-uuid');

// Unread count
final count = await notificationService.getUnreadCount();
```

---

## 👤 User Profile

```dart
final userService = UserService();

// Get profile
final user = await userService.getProfile();

// Update profile
await userService.updateProfile(
  name: 'John Updated',
  phone: '08199999999',
);

// Update password
await userService.updatePassword(
  currentPassword: 'old_password',
  newPassword: 'new_password',
);

// Upload profile image
final imageUrl = await userService.uploadProfileImage(xFile);
```

---

## 💳 Payments

```dart
final paymentService = PaymentService();

// Process payment
await paymentService.processPayment(
  orderId: 'order-uuid',
  paymentMethod: 'Bank Transfer',
);

// Check status
final payment = await paymentService.checkPaymentStatus('payment-uuid');
```

---

## 🎨 Banners

```dart
final bannerService = BannerService();
final banners = await bannerService.getBanners();
```

---

## ⚠️ Error Handling

```dart
import 'package:uts_kelompok1/core/network/api_exception.dart';

try {
  final result = await productService.getProducts();
} on ApiException catch (e) {
  print('Error: ${e.message}');
  
  // Validation errors (422)
  if (e.statusCode == 422) {
    final errors = e.validationErrors;
    print(errors);
  }
} catch (e) {
  print('Unexpected: $e');
}
```

---

## 🎯 Helper Methods

### ProductModel
```dart
product.priceValue              // double
product.discountPriceValue      // double
product.ratingValue             // double
product.hasDiscount             // bool
product.discountPercentage      // double
product.primaryImage            // String
```

### CartModel
```dart
cart.totalAmountValue           // double
cart.itemCount                  // int
cart.totalQuantity              // int
```

### OrderModel
```dart
order.subtotalValue             // double
order.totalAmountValue          // double
order.isPending                 // bool
order.isDelivered               // bool
order.isPaid                    // bool
```

### PaginationModel
```dart
pagination.hasNextPage          // bool
pagination.hasPreviousPage      // bool
```

---

## 📱 With Provider

```dart
// 1. Create provider
class ProductProvider with ChangeNotifier {
  final ProductService _service = ProductService();
  List<ProductModel> products = [];
  
  Future<void> load() async {
    final result = await _service.getProducts();
    products = result['products'];
    notifyListeners();
  }
}

// 2. Register in main.dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => CartProvider()),
  ],
  child: MyApp(),
)

// 3. Use in widgets
final provider = Provider.of<ProductProvider>(context);
// or
final provider = context.watch<ProductProvider>();
```

---

## 🔑 Key Points

1. **Base URL**: Must configure in `api_config.dart`
2. **Token**: Auto-saved on login/register
3. **Errors**: Always use try-catch
4. **Pagination**: Check `hasNextPage` before loading more
5. **Images**: Use `CachedNetworkImage` for better performance
6. **Prices**: Use helper methods (`.priceValue`, `.totalAmountValue`)

---

**For detailed examples, see `API_INTEGRATION_GUIDE.md`**
