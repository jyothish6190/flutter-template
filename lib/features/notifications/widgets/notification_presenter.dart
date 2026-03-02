import 'package:flutter/material.dart';
import 'notification_list_item.dart';
import 'notification_view_data.dart';

/// Presenter: receives data and events; child widgets receive data and pass events up.
class NotificationPresenter extends StatelessWidget {
  const NotificationPresenter({
    super.key,
    required this.data,
    required this.onMarkAsRead,
    required this.onMarkAllAsRead,
    required this.onClearAll,
  });

  final NotificationViewData data;
  final void Function(String id) onMarkAsRead;
  final VoidCallback onMarkAllAsRead;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        automaticallyImplyLeading: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all),
            tooltip: 'Mark all as read',
            onPressed: onMarkAllAsRead,
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear all',
            onPressed: onClearAll,
          ),
        ],
      ),
      body: data.notifications.isEmpty
          ? const Center(child: Text('No notifications'))
          : ListView.separated(
              itemCount: data.notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final notification = data.notifications[index];
                return NotificationListItem(
                  notification: notification,
                  onTap: () => onMarkAsRead(notification.id),
                );
              },
            ),
    );
  }
}
