class ApiConfig {
  // Base URL - Change this to your server IP
  static const String baseUrl = 'http://192.168.0.116:8000/api';
  
  // Alternative for Android emulator
  // static const String baseUrl = 'http://10.0.2.2:8000/api';
  
  // For real device, use your machine's IP address
  // static const String baseUrl = 'http://192.168.1.xxx:8000/api';
  
  // Socket timeout
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Storage URLs
  static const String storageUrl = 'http://192.168.0.116:8000/storage';
  
  // SharedPreferences keys
  static const String accessTokenKey = 'access_token';
  static const String userIdKey = 'user_id';
  static const String userDataKey = 'user_data';
}
