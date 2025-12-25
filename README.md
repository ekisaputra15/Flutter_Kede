# 🛒 Kede - Grocery Mobile App

A comprehensive Flutter grocery mobile app with complete Laravel backend API integration.

## ✨ Features

- 🔐 **Authentication**: Register, Login, Logout, Password Reset
- 🛍️ **Products**: Browse, Search, Filter, Product Details
- 🛒 **Shopping Cart**: Add, Update, Remove items
- 📦 **Orders**: Checkout, Order History, Order Tracking
- ⭐ **Reviews**: Rate and review products
- ❤️ **Favorites**: Wishlist management
- 📍 **Addresses**: Multiple delivery addresses
- 🔔 **Notifications**: Push notifications
- 👤 **Profile**: User profile management
- 💳 **Payments**: Multiple payment methods

## 🚀 Quick Start

### Prerequisites
- Flutter SDK (>=3.0.0)
- Laravel Backend running
- Android Studio / VS Code

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd "Kede - Grocery Mobile App"
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Generate model code**
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. **Configure API**
Edit `lib/core/config/api_config.dart` and update the base URL:
```dart
static const String baseUrl = 'http://YOUR_SERVER_IP:8000/api';
```

5. **Run the app**
```bash
flutter run
```

## 📚 Documentation

### Essential Reading
1. **[API_INTEGRATION_GUIDE.md](API_INTEGRATION_GUIDE.md)** - Complete API usage guide with examples
2. **[API_QUICK_REFERENCE.md](API_QUICK_REFERENCE.md)** - Quick reference for all API calls
3. **[IMPLEMENTATION_SUMMARY.md](IMPLEMENTATION_SUMMARY.md)** - What has been implemented
4. **[API_INTEGRATION_CHECKLIST.md](API_INTEGRATION_CHECKLIST.md)** - Setup and testing checklist
5. **[API_ARCHITECTURE.md](API_ARCHITECTURE.md)** - Architecture and diagrams

### Quick Links
- 🏗️ [Architecture Overview](API_ARCHITECTURE.md#architecture)
- 📖 [Usage Examples](API_INTEGRATION_GUIDE.md#usage-examples)
- ⚠️ [Troubleshooting](API_INTEGRATION_CHECKLIST.md#troubleshooting-checklist)
- 🎯 [Quick Reference](API_QUICK_REFERENCE.md)

## 🏗️ Project Structure

```
lib/
├── core/                      # Core functionality
│   ├── config/               # Configuration
│   │   └── api_config.dart
│   └── network/              # Network layer
│       ├── dio_client.dart
│       └── api_exception.dart
├── models/                   # Data models (12 models)
├── services/                 # API services (12 services)
│   └── api/
├── providers/                # State management
├── screens/                  # UI screens
│   └── examples/            # Example implementations
└── widgets/                  # Reusable widgets
```

## 🔧 Configuration

### Android Emulator
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

### iOS Simulator
```dart
static const String baseUrl = 'http://localhost:8000/api';
```

### Real Device
```dart
static const String baseUrl = 'http://192.168.x.x:8000/api';
```

## 📊 API Coverage

- ✅ 49 Endpoints implemented
- ✅ 12 Service modules
- ✅ 12 Data models
- ✅ Complete error handling
- ✅ Token management
- ✅ Image uploads
- ✅ Pagination support

## 🎯 Usage Example

```dart
import 'package:uts_kelompok1/services/api/api_services.dart';

// Login
final authService = AuthService();
await authService.login(
  email: 'user@example.com',
  password: 'password',
);

// Get Products
final productService = ProductService();
final result = await productService.getProducts();
final products = result['products'] as List<ProductModel>;

// Add to Cart
final cartService = CartService();
await cartService.addToCart(
  productId: 'product-uuid',
  quantity: 1,
);
```

See [API_INTEGRATION_GUIDE.md](API_INTEGRATION_GUIDE.md) for more examples.

## 🧪 Testing

1. Ensure backend is running
2. Update `api_config.dart` with correct URL
3. Run the app
4. Check example screens in `lib/screens/examples/`

## 🐛 Troubleshooting

**Connection Issues?**
- Check backend server is running
- Verify base URL is correct
- Both devices on same network
- Check firewall settings

**Authentication Issues?**
- Token may be expired
- Check SharedPreferences
- Verify API response

See [API_INTEGRATION_CHECKLIST.md](API_INTEGRATION_CHECKLIST.md) for detailed troubleshooting.

## 📦 Dependencies

### Main Dependencies
- `dio` - HTTP client
- `provider` - State management
- `shared_preferences` - Local storage
- `cached_network_image` - Image caching
- `image_picker` - Image selection
- `pretty_dio_logger` - Request logging

### Dev Dependencies
- `json_serializable` - JSON code generation
- `build_runner` - Build tool

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Open a Pull Request

## 📄 License

This project is part of a university assignment.

## 👥 Team

Kelompok 1 - UTS Mobile Web Praktik

## 📞 Support

Need help? Check the documentation:
- [Integration Guide](API_INTEGRATION_GUIDE.md)
- [Quick Reference](API_QUICK_REFERENCE.md)
- [Checklist](API_INTEGRATION_CHECKLIST.md)

---

**Happy Coding! 🚀**

"# Flutter_Kede" 
