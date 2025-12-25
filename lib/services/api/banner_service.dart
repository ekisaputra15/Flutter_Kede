import '../../core/network/dio_client.dart';
import '../../models/banner_model.dart';

class BannerService {
  final DioClient _dioClient = DioClient();
  
  /// Get active banners
  Future<List<BannerModel>> getBanners() async {
    final response = await _dioClient.get('/banners');
    final List<dynamic> data = response.data['data'];
    
    return data.map((json) => BannerModel.fromJson(json)).toList();
  }
}
