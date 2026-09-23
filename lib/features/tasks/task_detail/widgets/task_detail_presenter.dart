import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/utils/date_formatter.dart';
import '../../../../../core/widgets/widgets.dart';
import '../../../../../domain/entities/task.dart';

/// Presenter: receives task data and events; child widgets receive data and pass events up.
class TaskDetailPresenter extends StatelessWidget {
  const TaskDetailPresenter({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: onEdit,
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: onDelete,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StatusCard(
              isCompleted: task.isCompleted,
              completedText: 'Completed',
              activeText: 'Active',
              completedSubtext: 'This task has been completed',
              activeSubtext: 'This task is still active',
              onToggle: (_) => onToggle(),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionLabel('Title'),
            const SizedBox(height: AppSpacing.sm),
            Text(task.title, style: AppTypography.h2),
            const SizedBox(height: AppSpacing.xl),
            const SectionLabel('Description'),
            const SizedBox(height: AppSpacing.sm),
            Text(
              task.description.isNotEmpty
                  ? task.description
                  : 'No description provided',
              style: AppTypography.body1.copyWith(
                color: task.description.isEmpty
                    ? AppColors.textMuted
                    : AppColors.onSurface,
                fontStyle: task.description.isEmpty
                    ? FontStyle.italic
                    : FontStyle.normal,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            const SectionLabel('Due Date'),
            const SizedBox(height: AppSpacing.sm),
            if (task.dueDate != null)
              DateBadge(
                date: task.dueDate!,
                isOverdue: DateFormatter.isOverdue(task.dueDate!),
                showOverdue: true,
              )
            else
              const Text(
                'No due date set',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontStyle: FontStyle.italic,
                ),
              ),
            const SizedBox(height: AppSpacing.xl),
            const SectionLabel('Created'),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: AppColors.textMuted),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  DateFormat('MMM d, yyyy • hh:mm a').format(task.createdAt),
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
