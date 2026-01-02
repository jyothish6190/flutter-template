import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/app_notification.dart';

class NotificationState {
  final List<AppNotification> notifications;

  NotificationState({this.notifications = const []});
}

class NotificationNotifier extends Notifier<NotificationState> {
  @override
  NotificationState build() {
    // Mock initial data
    return NotificationState(
      notifications: List.generate(
        5,
        (index) => AppNotification(
          id: '$index',
          title: 'Notification $index',
          message: 'This is the detail message for notification $index',
          createdAt: DateTime.now().subtract(Duration(hours: index)),
          isRead: index > 2, 
        ),
      ),
    );
  }

  void markAsRead(String id) {
    state = NotificationState(
      notifications: state.notifications.map((n) {
        if (n.id == id) {
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList(),
    );
  }
  
  void markAllAsRead() {
     state = NotificationState(
      notifications: state.notifications.map((n) => n.copyWith(isRead: true)).toList(),
    );
  }

  void clearAll() {
    state = NotificationState(notifications: []);
  }
}

final notificationProvider = NotifierProvider<NotificationNotifier, NotificationState>(NotificationNotifier.new);
