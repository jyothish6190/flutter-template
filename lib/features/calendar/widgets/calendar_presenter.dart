import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import 'calendar_task_item.dart';
import 'calendar_view_data.dart';
import 'calendar_note_item.dart';

final _calendarDateFormat = DateFormat('MMMM d, yyyy');

/// Presenter: receives data and events; child widgets receive data and pass events up.
class CalendarPresenter extends StatelessWidget {
  const CalendarPresenter({
    super.key,
    required this.data,
    required this.onDaySelected,
    required this.onFormatChanged,
    required this.onPageChanged,
    required this.onTaskToggle,
  });

  final CalendarViewData data;
  final void Function(DateTime selectedDay, DateTime focusedDay) onDaySelected;
  final void Function(CalendarFormat format) onFormatChanged;
  final void Function(DateTime focusedDay) onPageChanged;
  final void Function(String taskId) onTaskToggle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        automaticallyImplyLeading: false,
        actions: const [NotificationIcon()],
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: data.focusedDay,
            selectedDayPredicate: (day) =>
                isSameDay(data.selectedDay, day),
            calendarFormat: data.calendarFormat,
            onDaySelected: onDaySelected,
            onFormatChanged: onFormatChanged,
            onPageChanged: onPageChanged,
            eventLoader: data.eventLoader,
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                color: AppColors.primary.withAlpha(100),
                shape: BoxShape.circle,
              ),
              selectedDecoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              markerDecoration: BoxDecoration(
                color: AppColors.primary.withAlpha(150),
                shape: BoxShape.circle,
              ),
              markersMaxCount: 2,
            ),
            headerStyle: const HeaderStyle(
              formatButtonVisible: true,
              titleCentered: true,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (data.selectedDay != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  const Icon(Icons.event, size: 20, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.xs),
                  H3(_calendarDateFormat.format(data.selectedDay!)),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: (data.selectedTasks.isEmpty && data.selectedNotes.isEmpty)
                ? const Center(
                    child: BodyText('No tasks or notes for this day'),
                  )
                : ListView(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    children: [
                      if (data.selectedTasks.isNotEmpty) ...[
                        Row(
                          children: [
                            const Icon(Icons.task_alt,
                                size: 18, color: AppColors.primary),
                            const SizedBox(width: AppSpacing.xs),
                            Subtitle('Tasks (${data.selectedTasks.length})'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: data.selectedTasks.length,
                          itemBuilder: (context, index) {
                            final task = data.selectedTasks[index];
                            return CalendarTaskItem(
                              task: task,
                              onToggle: () => onTaskToggle(task.id),
                            );
                          },
                        ),
                      ],
                      if (data.selectedTasks.isNotEmpty &&
                          data.selectedNotes.isNotEmpty)
                        const SizedBox(height: AppSpacing.lg),
                      if (data.selectedNotes.isNotEmpty) ...[
                        Row(
                          children: [
                            const Icon(Icons.note,
                                size: 18, color: AppColors.primary),
                            const SizedBox(width: AppSpacing.xs),
                            Subtitle('Notes (${data.selectedNotes.length})'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: data.selectedNotes.length,
                          itemBuilder: (context, index) {
                            final note = data.selectedNotes[index];
                            return CalendarNoteItem(note: note);
                          },
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
