import '../../core/network/dio_client.dart';
import '../../models/favorite_model.dart';
import '../../models/pagination_model.dart';

class FavoriteService {
  final DioClient _dioClient = DioClient();
  
  /// Get favorite products
  Future<Map<String, dynamic>> getFavorites({
    int page = 1,
    int limit = 10,
  }) async {
    final response = await _dioClient.get(
      '/favorites',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    
    final List<dynamic> data = response.data['data'];
    final favorites = data.map((json) => FavoriteModel.fromJson(json)).toList();
    
    final pagination = response.data['pagination'] != null
        ? PaginationModel.fromJson(response.data['pagination'])
        : null;
    
    return {
      'favorites': favorites,
      'pagination': pagination,
    };
  }
  
  /// Add product to favorites
  Future<FavoriteModel> addToFavorites(String productId) async {
    final response = await _dioClient.post(
      '/favorites',
      data: {'product_id': productId},
    );
    
    return FavoriteModel.fromJson(response.data['data']);
  }
  
  /// Remove product from favorites
  Future<void> removeFromFavorites(String productId) async {
    await _dioClient.delete('/favorites/$productId');
  }
  
  /// Check if product is in favorites
  Future<bool> isFavorite(String productId) async {
    try {
      final result = await getFavorites();
      final favorites = result['favorites'] as List<FavoriteModel>;
      return favorites.any((fav) => fav.productId == productId);
    } catch (_) {
      return false;
    }
  }
  
  /// Toggle favorite status
  Future<bool> toggleFavorite(String productId) async {
    final isFav = await isFavorite(productId);
    
    if (isFav) {
      await removeFromFavorites(productId);
      return false;
    } else {
      await addToFavorites(productId);
      return true;
    }
  }
}
