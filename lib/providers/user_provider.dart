import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import '../models/user_model.dart';
import '../services/api/user_service.dart';
import '../core/network/api_exception.dart';

class UserProvider with ChangeNotifier {
  final UserService _userService = UserService();
  
  UserModel? _user;
  bool _isLoading = false;
  String? _error;
  
  // Getters
  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Load user profile
  Future<void> loadProfile() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _user = await _userService.getProfile();
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Update profile
  Future<bool> updateProfile({String? name, String? phone}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _user = await _userService.updateProfile(name: name, phone: phone);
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
  
  // Update password
  Future<bool> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      await _userService.updatePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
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
  
  // Upload profile image
  Future<bool> uploadProfileImage(XFile image) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final imageUrl = await _userService.uploadProfileImage(image);
      if (_user != null) {
        // Update local user object with new image URL
        // Note: You may need to reload the full profile
        await loadProfile();
      }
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
  
  void clearError() {
    _error = null;
    notifyListeners();
  }
  
  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }
}
