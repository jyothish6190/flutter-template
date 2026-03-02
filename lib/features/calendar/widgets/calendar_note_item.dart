import 'package:flutter/material.dart';
import '../../../core/design_system/design_system.dart';
import '../../../domain/entities/note.dart';

/// Child presenter: receives note data only (no events).
class CalendarNoteItem extends StatelessWidget {
  const CalendarNoteItem({super.key, required this.note});

  final Note note;

  @override
  Widget build(BuildContext context) {
    return Card(
      key: ValueKey(note.id),
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: const Icon(Icons.note_outlined, color: AppColors.primary),
        title: Text(note.title),
        subtitle: note.content.isNotEmpty
            ? Text(
                note.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              )
            : null,
      ),
    );
  }
}
