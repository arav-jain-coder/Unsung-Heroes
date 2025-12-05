import 'package:flutter/foundation.dart';
import '../data/models/notification_model.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel> _notifications = [];
  List<NotificationModel> get notifications => _notifications;

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Load notifications
  Future<void> loadNotifications(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // In real app, fetch from API
      // For now, using mock data
      _notifications = _getMockNotifications(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading notifications: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mark notification as read
  Future<void> markAsRead(String notificationId) async {
    try {
      final index = _notifications.indexWhere((n) => n.id == notificationId);
      if (index != -1) {
        _notifications[index] = _notifications[index].copyWith(isRead: true);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error marking notification as read: $e');
    }
  }

  // Mark all as read
  Future<void> markAllAsRead() async {
    try {
      _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('Error marking all as read: $e');
    }
  }

  // Add notification
  void addNotification(NotificationModel notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  // Delete notification
  Future<void> deleteNotification(String notificationId) async {
    try {
      _notifications.removeWhere((n) => n.id == notificationId);
      notifyListeners();
    } catch (e) {
      debugPrint('Error deleting notification: $e');
    }
  }

  // Clear all notifications
  Future<void> clearAll() async {
    try {
      _notifications.clear();
      notifyListeners();
    } catch (e) {
      debugPrint('Error clearing notifications: $e');
    }
  }

  // Mock notifications
  List<NotificationModel> _getMockNotifications(String userId) {
    return [
      NotificationModel(
        id: '1',
        userId: userId,
        type: NotificationType.salute,
        title: '👏 New Salute!',
        message: 'Priya Sharma saluted your story about Ramesh Kumar',
        imageUrl: 'https://i.pravatar.cc/150?img=5',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      NotificationModel(
        id: '2',
        userId: userId,
        type: NotificationType.comment,
        title: '💬 New Comment!',
        message: 'Arjun Patel commented on your hero story',
        imageUrl: 'https://i.pravatar.cc/150?img=12',
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      NotificationModel(
        id: '3',
        userId: userId,
        type: NotificationType.badge,
        title: '🏆 Achievement Unlocked!',
        message: 'You earned the "Community Contributor" badge!',
        isRead: true,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      NotificationModel(
        id: '4',
        userId: userId,
        type: NotificationType.campaign,
        title: '📢 New Campaign!',
        message: 'Join the "Respect Every Worker" campaign',
        imageUrl: 'https://picsum.photos/id/1/200/200',
        isRead: true,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
    ];
  }
}