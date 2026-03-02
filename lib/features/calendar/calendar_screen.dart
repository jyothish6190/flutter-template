import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../domain/entities/note.dart';
import '../../domain/entities/task.dart';
import '../notes/providers/note_provider.dart';
import '../tasks/providers/task_provider.dart';
import 'widgets/calendar_presenter.dart';
import 'widgets/calendar_view_data.dart';

/// Container: handles task/note state, calendar UI state, event cache, task toggle.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  final Map<DateTime, List<dynamic>> _eventCache = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  List<Task> _getTasksForDay(DateTime day, List<Task> allTasks) {
    return allTasks.where((task) {
      if (task.dueDate == null) return false;
      return isSameDay(task.dueDate, day);
    }).toList();
  }

  List<Note> _getNotesForDay(DateTime day, List<Note> allNotes) {
    return allNotes.where((note) {
      if (note.date == null) return false;
      return isSameDay(note.date, day);
    }).toList();
  }

  List<dynamic> _getCachedEvents(DateTime day, List<Task> tasks, List<Note> notes) {
    final key = DateTime(day.year, day.month, day.day);
    if (!_eventCache.containsKey(key)) {
      _eventCache[key] = [
        ..._getTasksForDay(day, tasks),
        ..._getNotesForDay(day, notes),
      ];
    }
    return _eventCache[key]!;
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskProvider);
    final noteState = ref.watch(noteProvider);

    ref.listen(taskProvider, (previous, next) {
      if (previous?.tasks != next.tasks) _eventCache.clear();
    });
    ref.listen(noteProvider, (previous, next) {
      if (previous?.notes != next.notes) _eventCache.clear();
    });

    final selectedTasks = _selectedDay != null
        ? _getTasksForDay(_selectedDay!, taskState.tasks)
        : <Task>[];
    final selectedNotes = _selectedDay != null
        ? _getNotesForDay(_selectedDay!, noteState.notes)
        : <Note>[];

    final data = CalendarViewData(
      focusedDay: _focusedDay,
      selectedDay: _selectedDay,
      calendarFormat: _calendarFormat,
      selectedTasks: selectedTasks,
      selectedNotes: selectedNotes,
      eventLoader: (day) =>
          _getCachedEvents(day, taskState.tasks, noteState.notes),
    );

    return CalendarPresenter(
      data: data,
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
      },
      onFormatChanged: (format) =>
          setState(() => _calendarFormat = format),
      onPageChanged: (focusedDay) => setState(() => _focusedDay = focusedDay),
      onTaskToggle: (taskId) =>
          ref.read(taskProvider.notifier).toggleTask(taskId),
    );
  }
}
