import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../../../domain/entities/task.dart';

/// Child presenter: receives task data and passes toggle event to parent.
class CalendarTaskItem extends StatelessWidget {
  const CalendarTaskItem({
    super.key,
    required this.task,
    required this.onToggle,
  });

  final Task task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: ValueKey(task.id),
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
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
        subtitle: task.description.isNotEmpty
            ? Text(task.description)
            : null,
      ),
    );
  }
}
