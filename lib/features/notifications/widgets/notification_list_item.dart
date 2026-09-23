import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../../../domain/entities/app_notification.dart';

/// Child presenter: receives notification data and passes tap event to parent.
class NotificationListItem extends StatelessWidget {
  const NotificationListItem({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  static String _formatDate(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${diff.inDays}d ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: notification.isRead
          ? AppColors.transparent
          : AppColors.primary.withAlpha(20),
      leading: CircleAvatar(
        backgroundColor:
            notification.isRead ? AppColors.divider : AppColors.primary,
        child: Icon(
          Icons.notifications,
          color: notification.isRead ? AppColors.textMuted : AppColors.onPrimary,
          size: 20,
        ),
      ),
      title: Text(
        notification.title,
        style: notification.isRead
            ? const TextStyle(fontWeight: FontWeight.normal)
            : const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(notification.message),
      trailing: Text(
        _formatDate(notification.createdAt),
        style: AppTypography.caption,
      ),
      onTap: onTap,
    );
  }
}
