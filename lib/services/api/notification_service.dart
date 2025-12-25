import '../../core/network/dio_client.dart';
import '../../models/notification_model.dart';
import '../../models/pagination_model.dart';

class NotificationService {
  final DioClient _dioClient = DioClient();
  
  /// Get notifications
  Future<Map<String, dynamic>> getNotifications({
    int page = 1,
    int limit = 10,
  }) async {
    final response = await _dioClient.get(
      '/notifications',
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );
    
    final List<dynamic> data = response.data['data'];
    final notifications = data.map((json) => NotificationModel.fromJson(json)).toList();
    
    final pagination = response.data['pagination'] != null
        ? PaginationModel.fromJson(response.data['pagination'])
        : null;
    
    return {
      'notifications': notifications,
      'pagination': pagination,
    };
  }
  
  /// Mark notification as read
  Future<void> markAsRead(String notificationId) async {
    await _dioClient.put('/notifications/$notificationId/read');
  }
  
  /// Mark all notifications as read
  Future<void> markAllAsRead() async {
    await _dioClient.put('/notifications/read-all');
  }
  
  /// Delete notification
  Future<void> deleteNotification(String notificationId) async {
    await _dioClient.delete('/notifications/$notificationId');
  }
  
  /// Get unread count
  Future<int> getUnreadCount() async {
    final result = await getNotifications(limit: 100);
    final notifications = result['notifications'] as List<NotificationModel>;
    return notifications.where((notif) => !notif.isRead).length;
  }
}
