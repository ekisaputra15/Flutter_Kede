import 'package:dio/dio.dart';
import '../../core/network/dio_client.dart';
import '../../models/product_model.dart';
import '../../models/pagination_model.dart';

class ProductService {
  final DioClient _dioClient = DioClient();
  
  /// Get all products with filters
  Future<Map<String, dynamic>> getProducts({
    int page = 1,
    int limit = 10,
    String? sort,
    double? minPrice,
    double? maxPrice,
    String? categoryId,
    String? search,
  }) async {
    final response = await _dioClient.get(
      '/products',
      queryParameters: {
        'page': page,
        'limit': limit,
        if (sort != null) 'sort': sort,
        if (minPrice != null) 'minPrice': minPrice,
        if (maxPrice != null) 'maxPrice': maxPrice,
        if (categoryId != null) 'category': categoryId,
        if (search != null) 'search': search,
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
  
  /// Get product detail by ID
  Future<ProductModel> getProductDetail(String productId) async {
    final response = await _dioClient.get('/products/$productId');
    return ProductModel.fromJson(response.data['data']);
  }
  
  /// Search products
  Future<Map<String, dynamic>> searchProducts({
    required String query,
    int page = 1,
    int limit = 10,
  }) async {
    final response = await _dioClient.get(
      '/products/search',
      queryParameters: {
        'q': query,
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
  
  /// Get popular products
  Future<List<ProductModel>> getPopularProducts() async {
    final response = await _dioClient.get('/products/popular');
    final List<dynamic> data = response.data['data'];
    
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }
  
  /// Get products with deals/discounts
  Future<List<ProductModel>> getDeals() async {
    final response = await _dioClient.get('/products/deals');
    final List<dynamic> data = response.data['data'];
    
    return data.map((json) => ProductModel.fromJson(json)).toList();
  }

  /// Create a new product
  Future<ProductModel> createProduct(Map<String, dynamic> data, {String? imagePath}) async {
    final formData = FormData.fromMap(data);
    
    if (imagePath != null && imagePath.isNotEmpty) {
      formData.files.add(MapEntry(
        'images[]',
        await MultipartFile.fromFile(imagePath),
      ));
    }
    
    final response = await _dioClient.uploadFile('/products', formData: formData);
    return ProductModel.fromJson(response.data['data']);
  }

  /// Update an existing product
  Future<ProductModel> updateProduct(String id, Map<String, dynamic> data, {String? imagePath}) async {
    // Laravel doesn't support multipart with PUT method directly.
    // We use POST and add _method: PUT to the data.
    final formData = FormData.fromMap({
      ...data,
      '_method': 'PUT',
    });
    
    if (imagePath != null && imagePath.isNotEmpty) {
      formData.files.add(MapEntry(
        'images[]',
        await MultipartFile.fromFile(imagePath),
      ));
    }
    
    final response = await _dioClient.uploadFile('/products/$id', formData: formData);
    return ProductModel.fromJson(response.data['data']);
  }

  /// Delete a product
  Future<void> deleteProduct(String id) async {
    await _dioClient.delete('/products/$id');
  }
}
