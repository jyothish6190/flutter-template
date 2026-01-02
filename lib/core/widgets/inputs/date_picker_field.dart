import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

/// Reusable date picker widget with clear functionality
class DatePickerField extends StatelessWidget {
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onDateSelected;
  final String? labelPrefix;
  final String noDateLabel;

  const DatePickerField({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
    this.labelPrefix = 'Date',
    this.noDateLabel = 'No date',
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.calendar_today, color: AppColors.primary),
      title: Text(
        selectedDate == null
            ? noDateLabel
            : '$labelPrefix: ${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
      ),
      trailing: selectedDate != null
          ? IconButton(
              icon: const Icon(Icons.close, size: 20),
              onPressed: () => onDateSelected(null),
            )
          : null,
      onTap: () => _showDatePicker(context),
    );
  }

  Future<void> _showDatePicker(BuildContext context) async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      onDateSelected(date);
    }
  }
}
