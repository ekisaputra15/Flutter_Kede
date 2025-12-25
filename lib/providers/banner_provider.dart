import 'package:flutter/foundation.dart';
import '../models/banner_model.dart';
import '../services/api/banner_service.dart';
import '../core/network/api_exception.dart';

class BannerProvider with ChangeNotifier {
  final BannerService _bannerService = BannerService();
  
  List<BannerModel> _banners = [];
  bool _isLoading = false;
  String? _error;
  
  List<BannerModel> get banners => _banners;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  Future<void> loadBanners() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _banners = await _bannerService.getBanners();
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
