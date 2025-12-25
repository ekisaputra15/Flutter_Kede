# ✅ API Integration Checklist

Use this checklist to ensure your API integration is properly set up and working.

## 📋 Pre-Integration Checklist

### Backend Setup
- [ ] Backend server is running (Laravel)
- [ ] Database is set up and migrated
- [ ] Test API with Postman/Insomnia
- [ ] Note your server IP address

### Flutter Project
- [ ] All dependencies installed (`flutter pub get` completed)
- [ ] Model generation completed (`build_runner` executed)
- [ ] No compilation errors

---

## 🔧 Configuration Checklist

### 1. API Base URL
- [ ] Opened `lib/core/config/api_config.dart`
- [ ] Updated `baseUrl` with correct server address
- [ ] Chose correct URL for your device:
  - [ ] `http://10.0.2.2:8000/api` for Android Emulator
  - [ ] `http://localhost:8000/api` for iOS Simulator
  - [ ] `http://192.168.x.x:8000/api` for Real Device

### 2. Network Permissions (Android)
- [ ] Check `android/app/src/main/AndroidManifest.xml`
- [ ] Ensure `<uses-permission android:name="android.permission.INTERNET"/>` exists

### 3. App Transport Security (iOS)
For local development, you may need to allow HTTP:
- [ ] Check `ios/Runner/Info.plist`
- [ ] Add NSAppTransportSecurity configuration if needed

---

## 🧪 Testing Checklist

### Authentication Tests
- [ ] Test user registration
  - [ ] Success: User created, token saved
  - [ ] Error: Show proper validation messages
- [ ] Test user login
  - [ ] Success: Token saved, navigate to home
  - [ ] Error: Show "Invalid credentials"
- [ ] Test logout
  - [ ] Token cleared from storage
  - [ ] Navigate to login screen

### Product Tests
- [ ] Load product list
  - [ ] Products display correctly
  - [ ] Images load properly
  - [ ] Prices show correctly
- [ ] Test pagination
  - [ ] Load more products on scroll
  - [ ] Loading indicator shows
- [ ] Test search
  - [ ] Search results update
  - [ ] Empty state shows when no results

### Cart Tests
- [ ] Add product to cart
  - [ ] Cart count updates
  - [ ] Total amount updates
- [ ] Update quantity
  - [ ] Quantity changes
  - [ ] Total recalculates
- [ ] Remove item
  - [ ] Item removed from cart
  - [ ] Total updates

### Order Tests
- [ ] Create order
  - [ ] Order created successfully
  - [ ] Cart cleared after checkout
  - [ ] Order appears in history
- [ ] View order details
  - [ ] All information displays correctly
- [ ] Track order
  - [ ] Tracking history shows

---

## 🐛 Troubleshooting Checklist

### Connection Issues
If you get "Connection refused" or timeout errors:

- [ ] Backend server is running
- [ ] Check server is accessible from your device
  - [ ] Ping server IP from terminal
  - [ ] Try accessing in browser: `http://YOUR_IP:8000`
- [ ] Firewall not blocking port 8000
- [ ] Both devices on same network (for real device testing)
- [ ] Correct base URL in `api_config.dart`

### Authentication Issues
If you get 401 Unauthorized:

- [ ] Token exists in SharedPreferences
- [ ] Token is valid (not expired)
- [ ] Authorization header is being sent
  - [ ] Check Dio logger output
- [ ] Backend is validating tokens correctly

### Data Not Showing
If API returns data but UI doesn't update:

- [ ] Check model deserialization
  - [ ] Model fields match API response
  - [ ] Generated `.g.dart` files exist
- [ ] State management updating correctly
  - [ ] `notifyListeners()` called
  - [ ] `setState()` called
- [ ] Rebuild widget tree
  - [ ] Hot reload/restart

### Image Loading Issues
If images don't load:

- [ ] Image URLs are complete (not relative paths)
- [ ] Images accessible from device
  - [ ] Test URL in browser
- [ ] `CachedNetworkImage` configured correctly
- [ ] Error widget displays

---

## 📱 Device-Specific Checklist

### Testing on Android Emulator
- [ ] Using `http://10.0.2.2:8000/api`
- [ ] Internet permission in AndroidManifest.xml
- [ ] Cold boot emulator if issues persist

### Testing on iOS Simulator
- [ ] Using `http://localhost:8000/api`
- [ ] NSAppTransportSecurity configured for HTTP
- [ ] Reset simulator if issues persist

### Testing on Real Device
- [ ] Phone and computer on same WiFi
- [ ] Using computer's IP address (not localhost)
- [ ] Find IP with:
  - Windows: `ipconfig`
  - Mac/Linux: `ifconfig` or `ip addr`
- [ ] Firewall allows connections on port 8000

---

## 🎯 Code Quality Checklist

### Error Handling
- [ ] All API calls wrapped in try-catch
- [ ] User-friendly error messages shown
- [ ] Loading states managed properly
- [ ] Retry mechanisms implemented

### User Experience
- [ ] Loading indicators during API calls
- [ ] Pull-to-refresh on lists
- [ ] Empty states for no data
- [ ] Pagination for long lists
- [ ] Offline state handling

### Performance
- [ ] Images cached with `CachedNetworkImage`
- [ ] Pagination implemented correctly
- [ ] Debounce search inputs
- [ ] Lazy loading where possible

### Security
- [ ] Sensitive data not logged in production
- [ ] Token stored securely
- [ ] HTTPS used in production
- [ ] Input validation on client side

---

## 📊 Feature Completion Checklist

### Core Features
- [ ] User Authentication
  - [ ] Register
  - [ ] Login
  - [ ] Logout
  - [ ] Password reset
- [ ] Products
  - [ ] List products
  - [ ] Search products
  - [ ] Filter products
  - [ ] Product details
- [ ] Shopping Cart
  - [ ] Add to cart
  - [ ] Update quantity
  - [ ] Remove from cart
  - [ ] View cart
- [ ] Orders
  - [ ] Checkout
  - [ ] Order history
  - [ ] Order details
  - [ ] Track order
  - [ ] Cancel order

### Optional Features
- [ ] Favorites/Wishlist
- [ ] Product Reviews
- [ ] Notifications
- [ ] User Profile
- [ ] Address Management
- [ ] Payment Integration

---

## 🚀 Pre-Launch Checklist

### Configuration
- [ ] Update baseUrl to production server
- [ ] Use HTTPS in production
- [ ] Remove debug logging
- [ ] Configure proper error tracking

### Testing
- [ ] Test all user flows end-to-end
- [ ] Test on multiple devices
- [ ] Test different screen sizes
- [ ] Test different network conditions
- [ ] Test error scenarios

### Documentation
- [ ] API documentation reviewed
- [ ] Code comments added where needed
- [ ] README updated with setup instructions

---

## 📞 Need Help?

If you're stuck:

1. ✅ Go through this checklist again
2. 📖 Read `API_INTEGRATION_GUIDE.md`
3. 🔍 Check `API_QUICK_REFERENCE.md` for code examples
4. 📊 Review `IMPLEMENTATION_SUMMARY.md`
5. 🐛 Check console logs for errors
6. 🧪 Test API with Postman first

---

## ✨ Success Indicators

You'll know everything is working when:

- ✅ You can register a new user
- ✅ You can login and see token saved
- ✅ Products load with images
- ✅ You can add products to cart
- ✅ Cart total calculates correctly
- ✅ You can complete checkout
- ✅ Orders appear in history
- ✅ No errors in console
- ✅ App feels responsive and smooth

---

**When all checkboxes are ticked, you're ready to build! 🎉**
