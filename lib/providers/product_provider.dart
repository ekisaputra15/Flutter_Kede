import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import '../models/pagination_model.dart';
import '../services/api/product_service.dart';
import '../core/network/api_exception.dart';

class ProductProvider with ChangeNotifier {
  final ProductService _productService = ProductService();
  
  List<ProductModel> _products = [];
  List<ProductModel> _popularProducts = [];
  List<ProductModel> _dealsProducts = [];
  ProductModel? _selectedProduct;
  
  bool _isLoading = false;
  bool _isLoadingMore = false;
  String? _error;
  
  PaginationModel? _pagination;
  int _currentPage = 1;
  
  // Getters
  List<ProductModel> get products => _products;
  List<ProductModel> get popularProducts => _popularProducts;
  List<ProductModel> get dealsProducts => _dealsProducts;
  ProductModel? get selectedProduct => _selectedProduct;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  String? get error => _error;
  bool get hasMore => _pagination?.hasNextPage ?? false;
  
  // Load products
  Future<void> loadProducts({
    String? sort,
    double? minPrice,
    double? maxPrice,
    String? categoryId,
    String? search,
  }) async {
    _isLoading = true;
    _error = null;
    _currentPage = 1;
    notifyListeners();
    
    try {
      final result = await _productService.getProducts(
        page: 1,
        limit: 20,
        sort: sort,
        minPrice: minPrice,
        maxPrice: maxPrice,
        categoryId: categoryId,
        search: search,
      );
      
      _products = result['products'] as List<ProductModel>;
      _pagination = result['pagination'] as PaginationModel?;
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Load more products (pagination)
  Future<void> loadMoreProducts({
    String? sort,
    String? categoryId,
    String? search,
  }) async {
    if (_isLoadingMore || !hasMore) return;
    
    _isLoadingMore = true;
    notifyListeners();
    
    try {
      final result = await _productService.getProducts(
        page: _currentPage + 1,
        limit: 20,
        sort: sort,
        categoryId: categoryId,
        search: search,
      );
      
      final newProducts = result['products'] as List<ProductModel>;
      _products.addAll(newProducts);
      _pagination = result['pagination'] as PaginationModel?;
      _currentPage++;
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }
  
  // Load popular products
  Future<void> loadPopularProducts() async {
    try {
      _popularProducts = await _productService.getPopularProducts();
      notifyListeners();
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }
  
  // Load deals
  Future<void> loadDeals() async {
    try {
      _dealsProducts = await _productService.getDeals();
      notifyListeners();
    } on ApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }
  
  // Load product detail
  Future<void> loadProductDetail(String productId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _selectedProduct = await _productService.getProductDetail(productId);
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Search products
  Future<void> searchProducts(String query) async {
    _isLoading = true;
    _error = null;
    _currentPage = 1;
    notifyListeners();
    
    try {
      final result = await _productService.searchProducts(
        query: query,
        page: 1,
        limit: 20,
      );
      
      _products = result['products'] as List<ProductModel>;
      _pagination = result['pagination'] as PaginationModel?;
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Create product
  Future<bool> createProduct(Map<String, dynamic> data, {String? imagePath}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final newProduct = await _productService.createProduct(data, imagePath: imagePath);
      _products.insert(0, newProduct);
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Update product
  Future<bool> updateProduct(String id, Map<String, dynamic> data, {String? imagePath}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      final updatedProduct = await _productService.updateProduct(id, data, imagePath: imagePath);
      final index = _products.indexWhere((p) => p.id == id);
      if (index != -1) {
        _products[index] = updatedProduct;
      }
      if (_selectedProduct?.id == id) {
        _selectedProduct = updatedProduct;
      }
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Delete product
  Future<bool> deleteProduct(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      await _productService.deleteProduct(id);
      _products.removeWhere((p) => p.id == id);
      if (_selectedProduct?.id == id) {
        _selectedProduct = null;
      }
      return true;
    } on ApiException catch (e) {
      _error = e.message;
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
