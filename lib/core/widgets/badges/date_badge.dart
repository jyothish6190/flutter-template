import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../design_system/design_system.dart';

/// Badge widget for displaying dates with optional overdue indicator
class DateBadge extends StatelessWidget {
  final DateTime date;
  final bool showOverdue;
  final bool isOverdue;

  const DateBadge({
    super.key,
    required this.date,
    this.showOverdue = true,
    this.isOverdue = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: isOverdue
            ? AppColors.dangerContainer
            : AppColors.primary.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isOverdue
              ? AppColors.dangerOutline
              : AppColors.primary.withAlpha(50),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.calendar_today,
            size: 20,
            color: isOverdue ? AppColors.danger : AppColors.primary,
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            DateFormat('EEEE, MMMM d, yyyy').format(date),
            style: TextStyle(
              color: isOverdue ? AppColors.danger : AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (showOverdue && isOverdue) ...[
            const SizedBox(width: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.danger,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'OVERDUE',
                style: TextStyle(
                  color: AppColors.onPrimary,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
