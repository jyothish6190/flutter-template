import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

/// Status card widget for displaying completion status with toggle
class StatusCard extends StatelessWidget {
  final bool isCompleted;
  final String completedText;
  final String activeText;
  final String completedSubtext;
  final String activeSubtext;
  final ValueChanged<bool>? onToggle;

  const StatusCard({
    super.key,
    required this.isCompleted,
    this.completedText = 'Completed',
    this.activeText = 'Active',
    this.completedSubtext = 'This item has been completed',
    this.activeSubtext = 'This item is still active',
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isCompleted ? AppColors.successContainer : AppColors.infoContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(
              isCompleted ? Icons.check_circle : Icons.circle_outlined,
              color: isCompleted ? AppColors.success : AppColors.info,
              size: 32,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCompleted ? completedText : activeText,
                    style: AppTypography.h3.copyWith(
                      color: isCompleted ? AppColors.success : AppColors.info,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    isCompleted ? completedSubtext : activeSubtext,
                    style: AppTypography.caption,
                  ),
                ],
              ),
            ),
            if (onToggle != null)
              Switch(
                value: isCompleted,
                onChanged: onToggle,
              ),
          ],
        ),
      ),
    );
  }
}
