import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;
  
  ApiException({
    required this.message,
    this.statusCode,
    this.data,
  });
  
  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Connection timeout. Please check your internet connection.',
          statusCode: null,
        );
        
      case DioExceptionType.badResponse:
        return _handleResponseError(error.response);
        
      case DioExceptionType.cancel:
        return ApiException(
          message: 'Request cancelled',
          statusCode: null,
        );
        
      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection. Please check your network.',
          statusCode: null,
        );
        
      case DioExceptionType.badCertificate:
        return ApiException(
          message: 'Certificate error',
          statusCode: null,
        );
        
      case DioExceptionType.unknown:
      default:
        return ApiException(
          message: error.message ?? 'Something went wrong',
          statusCode: null,
        );
    }
  }
  
  static ApiException _handleResponseError(Response? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;
    
    switch (statusCode) {
      case 400:
        return ApiException(
          message: _extractMessage(data) ?? 'Bad request',
          statusCode: 400,
          data: data,
        );
        
      case 401:
        return ApiException(
          message: _extractMessage(data) ?? 'Unauthorized. Please login again.',
          statusCode: 401,
          data: data,
        );
        
      case 403:
        return ApiException(
          message: _extractMessage(data) ?? 'Access forbidden',
          statusCode: 403,
          data: data,
        );
        
      case 404:
        return ApiException(
          message: _extractMessage(data) ?? 'Resource not found',
          statusCode: 404,
          data: data,
        );
        
      case 422:
        // Validation error
        return ApiException(
          message: _extractValidationMessage(data) ?? 'Validation error',
          statusCode: 422,
          data: data,
        );
        
      case 500:
        return ApiException(
          message: _extractMessage(data) ?? 'Internal server error',
          statusCode: 500,
          data: data,
        );
        
      default:
        return ApiException(
          message: _extractMessage(data) ?? 'Something went wrong',
          statusCode: statusCode,
          data: data,
        );
    }
  }
  
  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] as String?;
    }
    return null;
  }
  
  static String? _extractValidationMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final errors = data['errors'];
      if (errors is Map<String, dynamic>) {
        final firstError = errors.values.first;
        if (firstError is List && firstError.isNotEmpty) {
          return firstError.first.toString();
        }
      }
      return data['message'] as String?;
    }
    return null;
  }
  
  Map<String, dynamic>? get validationErrors {
    if (statusCode == 422 && data is Map<String, dynamic>) {
      return data['errors'] as Map<String, dynamic>?;
    }
    return null;
  }
  
  @override
  String toString() => message;
}
