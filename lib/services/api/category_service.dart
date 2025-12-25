import '../../core/network/dio_client.dart';
import '../../models/category_model.dart';
import '../../models/product_model.dart';
import '../../models/pagination_model.dart';

class CategoryService {
  final DioClient _dioClient = DioClient();
  
  /// Get all categories
  Future<List<CategoryModel>> getCategories() async {
    final response = await _dioClient.get('/categories');
    final List<dynamic> data = response.data['data'];
    
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }
  
  /// Get category by ID
  Future<CategoryModel> getCategoryById(String id) async {
    final response = await _dioClient.get('/categories/$id');
    return CategoryModel.fromJson(response.data['data']);
  }
  
  /// Get products by category
  Future<Map<String, dynamic>> getCategoryProducts(
    String categoryId, {
    int page = 1,
    int limit = 10,
  }) async {
    final response = await _dioClient.get(
      '/categories/$categoryId/products',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    
    final List<dynamic> data = response.data['data'];
    final products = data.map((json) => ProductModel.fromJson(json)).toList();
    
    final pagination = response.data['pagination'] != null
        ? PaginationModel.fromJson(response.data['pagination'])
        : null;
    
    return {
      'products': products,
      'pagination': pagination,
    };
  }
}
