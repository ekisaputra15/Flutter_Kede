import 'package:shared_preferences/shared_preferences.dart';
import '../../core/config/api_config.dart';
import '../../core/network/dio_client.dart';
import '../../models/user_model.dart';

class AuthService {
  final DioClient _dioClient = DioClient();
  
  /// Register new user
  Future<AuthResponse> register({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    final response = await _dioClient.post(
      '/auth/register',
      data: {
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': password,
        if (phone != null) 'phone': phone,
      },
    );
    
    final authResponse = AuthResponse.fromJson(response.data['data']);
    await _saveToken(authResponse.accessToken);
    await _saveUserData(authResponse.user);
    
    return authResponse;
  }
  
  /// Login user
  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await _dioClient.post(
      '/auth/login',
      data: {
        'email': email,
        'password': password,
      },
    );
    
    final authResponse = AuthResponse.fromJson(response.data['data']);
    await _saveToken(authResponse.accessToken);
    await _saveUserData(authResponse.user);
    
    return authResponse;
  }
  
  /// Logout user
  Future<void> logout() async {
    try {
      await _dioClient.post('/auth/logout');
    } catch (_) {
      // Continue logout even if API call fails
    }
    
    await _clearLocalData();
  }
  
  /// Refresh access token
  Future<String> refreshToken() async {
    final response = await _dioClient.post('/auth/refresh-token');
    final newToken = response.data['data']['access_token'] as String;
    
    await _saveToken(newToken);
    return newToken;
  }
  
  /// Send password reset email
  Future<void> forgotPassword(String email) async {
    await _dioClient.post(
      '/auth/forgot-password',
      data: {'email': email},
    );
  }
  
  /// Reset password with token
  Future<void> resetPassword({
    required String token,
    required String email,
    required String password,
  }) async {
    await _dioClient.post(
      '/auth/reset-password',
      data: {
        'token': token,
        'email': email,
        'password': password,
        'password_confirmation': password,
      },
    );
  }
  
  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(ApiConfig.accessTokenKey) != null;
  }
  
  /// Get saved token
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(ApiConfig.accessTokenKey);
  }
  
  // Private helper methods
  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(ApiConfig.accessTokenKey, token);
  }
  
  Future<void> _saveUserData(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(ApiConfig.userIdKey, user.id);
    // You can save more user data if needed
  }
  
  Future<void> _clearLocalData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(ApiConfig.accessTokenKey);
    await prefs.remove(ApiConfig.userIdKey);
    await prefs.remove(ApiConfig.userDataKey);
  }
}
