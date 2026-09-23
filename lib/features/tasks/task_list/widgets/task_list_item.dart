import 'package:flutter/material.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/utils/date_formatter.dart';
import '../../../../../domain/entities/task.dart';

/// Child presenter: receives task data and events, passes events to parent.
class TaskListItem extends StatelessWidget {
  const TaskListItem({
    super.key,
    required this.task,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: AppColors.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.md),
        child: const Icon(Icons.delete, color: AppColors.onPrimary),
      ),
      onDismissed: (_) => onDelete(),
      child: Card(
        elevation: 0,
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: ListTile(
            leading: Checkbox(
              value: task.isCompleted,
              onChanged: (_) => onToggle(),
            ),
            title: Text(
              task.title,
              style: task.isCompleted
                  ? const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: AppColors.textMuted,
                    )
                  : null,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (task.description.isNotEmpty) Text(task.description),
                if (task.dueDate != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: DateFormatter.isOverdue(task.dueDate!)
                            ? AppColors.error
                            : AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        DateFormatter.formatSmart(task.dueDate!),
                        style: TextStyle(
                          fontSize: 12,
                          color: DateFormatter.isOverdue(task.dueDate!)
                              ? AppColors.error
                              : AppColors.textMutedStrong,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
