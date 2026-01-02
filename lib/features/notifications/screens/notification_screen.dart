import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../providers/notification_provider.dart';

class NotificationScreen extends ConsumerWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationProvider);
    final notifications = state.notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        automaticallyImplyLeading: true, 
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: 'Mark all as read',
            onPressed: () => ref.read(notificationProvider.notifier).markAllAsRead(),
          ),
           IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear all',
            onPressed: () => ref.read(notificationProvider.notifier).clearAll(),
          ),
        ],
      ),
      body: notifications.isEmpty
        ? const Center(child: Text('No notifications'))
        : ListView.separated(
            itemCount: notifications.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return ListTile(
                tileColor: notification.isRead ? Colors.transparent : AppColors.primary.withAlpha(20),
                leading: CircleAvatar(
                  backgroundColor: notification.isRead ? Colors.grey.shade300 : AppColors.primary,
                  child: Icon(
                    Icons.notifications, 
                    color: notification.isRead ? Colors.grey : Colors.white,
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
                onTap: () {
                  ref.read(notificationProvider.notifier).markAsRead(notification.id);
                },
              );
            },
          ),
    );
  }

  String _formatDate(DateTime date) {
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
}
