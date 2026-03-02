import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/notification_provider.dart';
import 'widgets/notification_presenter.dart';
import 'widgets/notification_view_data.dart';

/// Container: handles notification state and all actions (mark read, clear).
class NotificationScreen extends ConsumerWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationProvider);
    final data = NotificationViewData(notifications: state.notifications);

    return NotificationPresenter(
      data: data,
      onMarkAsRead: (id) =>
          ref.read(notificationProvider.notifier).markAsRead(id),
      onMarkAllAsRead: () =>
          ref.read(notificationProvider.notifier).markAllAsRead(),
      onClearAll: () => ref.read(notificationProvider.notifier).clearAll(),
    );
  }
}
