import 'package:flutter/material.dart';

/// Utility functions for formatting dates
class DateFormatter {
  DateFormatter._();

  /// Format date with smart labels (Today, Tomorrow, Yesterday)
  static String formatSmart(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    
    final difference = dateOnly.difference(today).inDays;
    
    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Tomorrow';
    } else if (difference == -1) {
      return 'Yesterday';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  /// Check if a date is in the past (excluding today)
  static bool isOverdue(DateTime dueDate) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dateOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
    return dateOnly.isBefore(today);
  }

  /// Format as simple DD/MM/YYYY
  static String formatSimple(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
