import 'package:flutter/foundation.dart';
import '../models/category_model.dart';
import '../services/api/category_service.dart';
import '../core/network/api_exception.dart';

class CategoryProvider with ChangeNotifier {
  final CategoryService _categoryService = CategoryService();
  
  List<CategoryModel> _categories = [];
  CategoryModel? _selectedCategory;
  bool _isLoading = false;
  String? _error;
  
  // Getters
  List<CategoryModel> get categories => _categories;
  CategoryModel? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Load all categories
  Future<void> loadCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _categories = await _categoryService.getCategories();
    } on ApiException catch (e) {
      _error = e.message;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Load category by ID
  Future<void> loadCategoryById(String id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _selectedCategory = await _categoryService.getCategoryById(id);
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
}
