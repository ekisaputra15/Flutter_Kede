import '../../core/network/dio_client.dart';
import '../../models/address_model.dart';

class AddressService {
  final DioClient _dioClient = DioClient();
  
  /// Get all addresses for current user
  Future<List<AddressModel>> getAddresses() async {
    final response = await _dioClient.get('/addresses');
    final List<dynamic> data = response.data['data'];
    
    return data.map((json) => AddressModel.fromJson(json)).toList();
  }
  
  /// Get address by ID
  Future<AddressModel> getAddressById(String id) async {
    final response = await _dioClient.get('/addresses/$id');
    return AddressModel.fromJson(response.data['data']);
  }
  
  /// Create new address
  Future<AddressModel> createAddress({
    required String label,
    required String recipientName,
    required String phone,
    required String fullAddress,
    required String city,
    required String province,
    required String postalCode,
    double? latitude,
    double? longitude,
    bool isDefault = false,
  }) async {
    final response = await _dioClient.post(
      '/addresses',
      data: {
        'label': label,
        'recipient_name': recipientName,
        'phone': phone,
        'full_address': fullAddress,
        'city': city,
        'province': province,
        'postal_code': postalCode,
        if (latitude != null) 'latitude': latitude,
        if (longitude != null) 'longitude': longitude,
        'is_default': isDefault,
      },
    );
    
    return AddressModel.fromJson(response.data['data']);
  }
  
  /// Update address
  Future<AddressModel> updateAddress(
    String addressId,
    Map<String, dynamic> data,
  ) async {
    final response = await _dioClient.put(
      '/addresses/$addressId',
      data: data,
    );
    
    return AddressModel.fromJson(response.data['data']);
  }
  
  /// Delete address
  Future<void> deleteAddress(String addressId) async {
    await _dioClient.delete('/addresses/$addressId');
  }
  
  /// Set address as default
  Future<AddressModel> setDefaultAddress(String addressId) async {
    final response = await _dioClient.put('/addresses/$addressId/default');
    return AddressModel.fromJson(response.data['data']);
  }
}
