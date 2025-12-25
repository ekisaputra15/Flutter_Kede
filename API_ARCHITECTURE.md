# 🏗️ API Integration Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                        Flutter App Layer                        │
└─────────────────────────────────────────────────────────────────┘
                                │
                    ┌───────────┴───────────┐
                    │                       │
            ┌───────▼────────┐      ┌──────▼───────┐
            │   UI Screens   │      │   Providers  │
            │ (StatefulWidget)│      │ (State Mgmt) │
            └───────┬────────┘      └──────┬───────┘
                    │                       │
                    └───────────┬───────────┘
                                │
┌─────────────────────────────────────────────────────────────────┐
│                       Service Layer                             │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │  AuthService │ ProductService │ CartService │ OrderService│  │
│  │  UserService │ AddressService │ ReviewService │ etc...    │  │
│  └──────────────────────────────────────────────────────────┘  │
└────────────────────────────────┬────────────────────────────────┘
                                 │
┌─────────────────────────────────────────────────────────────────┐
│                      Network Layer                              │
│  ┌──────────────────────────────────────────────────────────┐  │
│  │                    DioClient (Singleton)                  │  │
│  │  ┌────────────┐  ┌─────────────┐  ┌──────────────────┐  │  │
│  │  │   Auth     │  │   Logger    │  │  Error Handler   │  │  │
│  │  │Interceptor │  │ Interceptor │  │   Interceptor    │  │  │
│  │  └────────────┘  └─────────────┘  └──────────────────┘  │  │
│  └──────────────────────────────────────────────────────────┘  │
└────────────────────────────────┬────────────────────────────────┘
                                 │
                                 │ HTTP/HTTPS
                                 │
┌─────────────────────────────────────────────────────────────────┐
│                    Laravel Backend API                          │
│                    http://server:8000/api                       │
└─────────────────────────────────────────────────────────────────┘


═══════════════════════════════════════════════════════════════════

                        Data Flow Diagram

┌─────────┐         ┌──────────┐         ┌─────────┐
│  User   │────────▶│ Flutter  │────────▶│ Service │
│ Action  │         │  UI      │         │  Layer  │
└─────────┘         └──────────┘         └────┬────┘
                                              │
                                              ▼
                                         ┌─────────┐
                                         │  Dio    │
                                         │ Client  │
                                         └────┬────┘
                                              │
                                   ┌──────────┴──────────┐
                                   │  Add Auth Token     │
                                   │  Log Request        │
                                   └──────────┬──────────┘
                                              │
                                              ▼
                                         ┌─────────┐
                                         │ Laravel │
                                         │   API   │
                                         └────┬────┘
                                              │
                                   ┌──────────┴──────────┐
                                   │  Process Request    │
                                   │  Return JSON        │
                                   └──────────┬──────────┘
                                              │
                                              ▼
                                         ┌─────────┐
                                         │  Dio    │
                                         │Response │
                                         └────┬────┘
                                              │
                                   ┌──────────┴──────────┐
                                   │  Handle Errors      │
                                   │  Parse JSON         │
                                   └──────────┬──────────┘
                                              │
                                              ▼
                                         ┌─────────┐
                                         │  Model  │
                                         │  Object │
                                         └────┬────┘
                                              │
                                              ▼
                                         ┌─────────┐
                                         │ Update  │
                                         │   UI    │
                                         └─────────┘

═══════════════════════════════════════════════════════════════════

                      Project Structure

lib/
├── core/
│   ├── config/
│   │   └── api_config.dart              # API base URL & constants
│   └── network/
│       ├── dio_client.dart              # HTTP client setup
│       └── api_exception.dart           # Error handling
│
├── models/                              # Data models
│   ├── user_model.dart                  # User & Auth
│   ├── product_model.dart               # Products
│   ├── cart_model.dart                  # Shopping Cart
│   ├── order_model.dart                 # Orders
│   ├── address_model.dart               # Addresses
│   ├── review_model.dart                # Reviews
│   ├── favorite_model.dart              # Favorites
│   ├── notification_model.dart          # Notifications
│   ├── category_model.dart              # Categories
│   ├── banner_model.dart                # Banners
│   ├── payment_model.dart               # Payments
│   └── pagination_model.dart            # Pagination
│
├── services/
│   └── api/                             # API service layer
│       ├── auth_service.dart            # Authentication
│       ├── user_service.dart            # User management
│       ├── product_service.dart         # Products
│       ├── cart_service.dart            # Shopping cart
│       ├── order_service.dart           # Orders
│       ├── address_service.dart         # Addresses
│       ├── review_service.dart          # Reviews
│       ├── favorite_service.dart        # Favorites
│       ├── notification_service.dart    # Notifications
│       ├── category_service.dart        # Categories
│       ├── banner_service.dart          # Banners
│       ├── payment_service.dart         # Payments
│       └── api_services.dart            # Barrel export
│
├── providers/                           # State management
│   ├── auth_provider.dart               # Auth state
│   └── cart_provider.dart               # Cart state
│
└── screens/
    └── examples/                        # Example implementations
        ├── example_login_screen.dart    # Login example
        └── example_product_list_screen.dart  # Product list

═══════════════════════════════════════════════════════════════════

                   Authentication Flow

┌──────────┐
│  Login   │
│  Screen  │
└────┬─────┘
     │ 1. User enters credentials
     ▼
┌────────────┐
│AuthProvider│
└────┬───────┘
     │ 2. Call login()
     ▼
┌────────────┐
│AuthService │
└────┬───────┘
     │ 3. POST /auth/login
     ▼
┌────────────┐
│ DioClient  │────────┐
└────┬───────┘        │ 4. Add headers
     │                │    Log request
     │                ▼
     │          ┌──────────┐
     │          │Interceptor│
     │          └──────────┘
     │ 5. HTTP Request
     ▼
┌────────────┐
│ Laravel API│
└────┬───────┘
     │ 6. Validate & return token
     ▼
┌────────────┐
│ Response   │
└────┬───────┘
     │ 7. Parse JSON
     ▼
┌────────────┐
│ AuthResponse│
│  Model     │
└────┬───────┘
     │ 8. Save token to SharedPreferences
     ▼
┌────────────┐
│AuthProvider│
└────┬───────┘
     │ 9. Update state
     │    notifyListeners()
     ▼
┌────────────┐
│   UI       │
│  Updates   │
└────────────┘

═══════════════════════════════════════════════════════════════════

                  API Request with Token

┌──────────────┐
│ Any Screen   │
└──────┬───────┘
       │ 1. Call API method
       ▼
┌──────────────┐
│ Any Service  │
└──────┬───────┘
       │ 2. dio.get/post/put/delete
       ▼
┌──────────────┐
│  DioClient   │
└──────┬───────┘
       │
       ▼
┌──────────────────────────┐
│  Auth Interceptor        │
│  ┌────────────────────┐  │
│  │ 1. Get token from  │  │
│  │    SharedPreferences│  │
│  │ 2. Add to headers: │  │
│  │    Authorization:  │  │
│  │    Bearer {token}  │  │
│  └────────────────────┘  │
└──────┬───────────────────┘
       │
       ▼
┌──────────────┐
│ HTTP Request │
│ with Token   │
└──────────────┘

═══════════════════════════════════════════════════════════════════

                    Error Handling Flow

┌──────────────┐
│ API Request  │
└──────┬───────┘
       │
       ▼
   ┌───────┐
   │ Error?│
   └───┬───┘
       │
    ┌──┴──┐
    │ Yes │
    └──┬──┘
       │
       ▼
┌──────────────────┐
│  DioException    │
└──────┬───────────┘
       │
       ▼
┌──────────────────┐
│  ApiException    │
│  .fromDioError() │
└──────┬───────────┘
       │
    ┌──┴──────────────────┐
    │                     │
    ▼                     ▼
┌─────────┐          ┌─────────┐
│Network  │          │Response │
│Error    │          │Error    │
└────┬────┘          └────┬────┘
     │                    │
     ▼                    ▼
 Timeout           ┌──────────────┐
 No Internet       │ Status Code  │
                   └──────┬───────┘
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                 │
        ▼                 ▼                 ▼
    ┌─────┐           ┌─────┐          ┌─────┐
    │ 401 │           │ 422 │          │ 500 │
    └──┬──┘           └──┬──┘          └──┬──┘
       │                 │                 │
       ▼                 ▼                 ▼
  Unauthorized      Validation      Server Error
  Logout user       Extract errors   Generic message

═══════════════════════════════════════════════════════════════════

                  Key Components Explained

┌─────────────────────────────────────────────────────────────────┐
│ DioClient (Singleton)                                           │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ • Single instance for entire app                               │
│ • Manages all HTTP requests                                    │
│ • Adds authorization token automatically                       │
│ • Logs requests/responses in debug mode                        │
│ • Converts DioException to ApiException                        │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ Services                                                        │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ • One service per domain (Auth, Products, Cart, etc.)         │
│ • Contains business logic for API calls                        │
│ • Returns typed model objects                                  │
│ • Handles data transformation                                  │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ Models                                                          │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ • Represent API data structures                                │
│ • Auto-generated JSON serialization (.g.dart files)           │
│ • Include helper methods for convenience                       │
│ • Type-safe data handling                                      │
└─────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│ Providers (State Management)                                   │
│ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ │
│ • Manage application state                                     │
│ • Call services to fetch data                                  │
│ • Notify UI of changes                                         │
│ • Handle loading/error states                                  │
└─────────────────────────────────────────────────────────────────┘

═══════════════════════════════════════════════════════════════════
```

## 📊 Statistics

- **Total Files Created**: 40+
- **API Endpoints**: 49
- **Services**: 12
- **Models**: 12
- **Providers**: 2
- **Example Screens**: 2
- **Documentation Files**: 5

## 🎯 Coverage

### API Endpoints Coverage: 100%
- ✅ Authentication (6/6)
- ✅ User Management (4/4)
- ✅ Categories (3/3)
- ✅ Products (5/5)
- ✅ Shopping Cart (5/5)
- ✅ Addresses (6/6)
- ✅ Orders (5/5)
- ✅ Reviews (4/4)
- ✅ Favorites (3/3)
- ✅ Notifications (4/4)
- ✅ Payments (2/2)
- ✅ Banners (1/1)

### Features Implemented
- ✅ Token-based authentication
- ✅ Automatic token management
- ✅ Error handling & logging
- ✅ JSON serialization
- ✅ Pagination support
- ✅ Image uploads
- ✅ Search & filtering
- ✅ State management examples
- ✅ UI examples
- ✅ Comprehensive documentation
