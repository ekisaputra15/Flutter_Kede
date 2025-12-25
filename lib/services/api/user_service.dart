import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/network/dio_client.dart';
import '../../models/user_model.dart';

class UserService {
  final DioClient _dioClient = DioClient();
  
  /// Get current user profile
  Future<UserModel> getProfile() async {
    final response = await _dioClient.get('/users/profile');
    return UserModel.fromJson(response.data['data']);
  }
  
  /// Update user profile
  Future<UserModel> updateProfile({
    String? name,
    String? phone,
  }) async {
    final response = await _dioClient.put(
      '/users/profile',
      data: {
        if (name != null) 'name': name,
        if (phone != null) 'phone': phone,
      },
    );
    
    return UserModel.fromJson(response.data['data']);
  }
  
  /// Update user password
  Future<void> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _dioClient.put(
      '/users/password',
      data: {
        'current_password': currentPassword,
        'password': newPassword,
        'password_confirmation': newPassword,
      },
    );
  }
  
  /// Upload profile image
  Future<String> uploadProfileImage(XFile image) async {
    final formData = FormData.fromMap({
      'image': await MultipartFile.fromFile(
        image.path,
        filename: image.name,
      ),
    });
    
    final response = await _dioClient.uploadFile(
      '/users/profile-image',
      formData: formData,
    );
    
    return response.data['data']['profile_image'] as String;
  }
}
