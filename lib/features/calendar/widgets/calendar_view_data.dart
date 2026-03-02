import 'package:table_calendar/table_calendar.dart';
import '../../../domain/entities/note.dart';
import '../../../domain/entities/task.dart';

/// View data for calendar presenter.
class CalendarViewData {
  const CalendarViewData({
    required this.focusedDay,
    required this.selectedDay,
    required this.calendarFormat,
    required this.selectedTasks,
    required this.selectedNotes,
    required this.eventLoader,
  });
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final CalendarFormat calendarFormat;
  final List<Task> selectedTasks;
  final List<Note> selectedNotes;
  final List<dynamic> Function(DateTime day) eventLoader;
}
