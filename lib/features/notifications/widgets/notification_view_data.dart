import '../../../domain/entities/app_notification.dart';

/// View data for notification presenter.
class NotificationViewData {
  const NotificationViewData({required this.notifications});
  final List<AppNotification> notifications;
}
