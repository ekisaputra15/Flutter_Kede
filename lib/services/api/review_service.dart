import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/network/dio_client.dart';
import '../../models/review_model.dart';
import '../../models/pagination_model.dart';

class ReviewService {
  final DioClient _dioClient = DioClient();
  
  /// Get product reviews
  Future<Map<String, dynamic>> getProductReviews(
    String productId, {
    int page = 1,
    int limit = 10,
  }) async {
    final response = await _dioClient.get(
      '/products/$productId/reviews',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    
    final List<dynamic> data = response.data['data'];
    final reviews = data.map((json) => ReviewModel.fromJson(json)).toList();
    
    final pagination = response.data['pagination'] != null
        ? PaginationModel.fromJson(response.data['pagination'])
        : null;
    
    return {
      'reviews': reviews,
      'pagination': pagination,
    };
  }
  
  /// Create review
  Future<ReviewModel> createReview({
    required String orderId,
    required String productId,
    required int rating,
    String? comment,
    List<XFile>? images,
  }) async {
    final formData = FormData.fromMap({
      'product_id': productId,
      'rating': rating,
      if (comment != null) 'comment': comment,
      if (images != null && images.isNotEmpty)
        'images[]': await Future.wait(
          images.map((img) async => await MultipartFile.fromFile(
            img.path,
            filename: img.name,
          )),
        ),
    });
    
    final response = await _dioClient.uploadFile(
      '/orders/$orderId/reviews',
      formData: formData,
    );
    
    return ReviewModel.fromJson(response.data['data']);
  }
  
  /// Update review
  Future<ReviewModel> updateReview({
    required String reviewId,
    int? rating,
    String? comment,
    List<XFile>? images,
  }) async {
    final formData = FormData.fromMap({
      if (rating != null) 'rating': rating,
      if (comment != null) 'comment': comment,
      if (images != null && images.isNotEmpty)
        'images[]': await Future.wait(
          images.map((img) async => await MultipartFile.fromFile(
            img.path,
            filename: img.name,
          )),
        ),
    });
    
    final response = await _dioClient.uploadFile(
      '/reviews/$reviewId',
      formData: formData,
    );
    
    return ReviewModel.fromJson(response.data['data']);
  }
  
  /// Delete review
  Future<void> deleteReview(String reviewId) async {
    await _dioClient.delete('/reviews/$reviewId');
  }
}
