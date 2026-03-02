import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/widgets/widgets.dart';
import '../../tasks/providers/task_provider.dart';
import '../../notes/providers/note_provider.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/entities/note.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  
  // Cache for events to avoid recalculation
  Map<DateTime, List<dynamic>> _eventCache = {};
  
  // Static DateFormat instance to avoid recreating
  static final _dateFormat = DateFormat('MMMM d, yyyy');

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
  }

  // Clear cache when tasks or notes change
  void _clearEventCache() {
    _eventCache.clear();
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

  // Cached event loader
  List<dynamic> _getCachedEvents(DateTime day, List<Task> tasks, List<Note> notes) {
    final key = DateTime(day.year, day.month, day.day);
    
    if (!_eventCache.containsKey(key)) {
      final dayTasks = _getTasksForDay(day, tasks);
      final dayNotes = _getNotesForDay(day, notes);
      _eventCache[key] = [...dayTasks, ...dayNotes];
    }
    
    return _eventCache[key]!;
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskProvider);
    final noteState = ref.watch(noteProvider);
    
    // Clear cache when data changes
    ref.listen(taskProvider, (previous, next) {
      if (previous?.tasks != next.tasks) {
        _clearEventCache();
      }
    });
    
    ref.listen(noteProvider, (previous, next) {
      if (previous?.notes != next.notes) {
        _clearEventCache();
      }
    });
    
    final selectedTasks = _selectedDay != null 
        ? _getTasksForDay(_selectedDay!, taskState.tasks)
        : <Task>[];
    
    final selectedNotes = _selectedDay != null
        ? _getNotesForDay(_selectedDay!, noteState.notes)
        : <Note>[];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        automaticallyImplyLeading: false,
        actions: const [
          NotificationIcon(),
        ],
      ),
      body: Column(
        children: [
          TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            calendarFormat: _calendarFormat,
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
            eventLoader: (day) => _getCachedEvents(day, taskState.tasks, noteState.notes),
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
          if (_selectedDay != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  const Icon(Icons.event, size: 20, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.xs),
                  H3(_dateFormat.format(_selectedDay!)),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.sm),
          Expanded(
            child: (selectedTasks.isEmpty && selectedNotes.isEmpty)
                ? const Center(
                    child: BodyText('No tasks or notes for this day'),
                  )
                : ListView(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    children: [
                      if (selectedTasks.isNotEmpty) ...[
                        Row(
                          children: [
                            const Icon(Icons.task_alt, size: 18, color: AppColors.primary),
                            const SizedBox(width: AppSpacing.xs),
                            Subtitle('Tasks (${selectedTasks.length})'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        // Use ListView.builder for better performance
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: selectedTasks.length,
                          itemBuilder: (context, index) {
                            final task = selectedTasks[index];
                            return Card(
                              key: ValueKey(task.id),
                              margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                              child: ListTile(
                                leading: Checkbox(
                                  value: task.isCompleted,
                                  onChanged: (_) {
                                    ref.read(taskProvider.notifier).toggleTask(task.id);
                                  },
                                ),
                                title: Text(
                                  task.title,
                                  style: task.isCompleted
                                      ? const TextStyle(
                                          decoration: TextDecoration.lineThrough,
                                          color: Colors.grey,
                                        )
                                      : null,
                                ),
                                subtitle: task.description.isNotEmpty
                                    ? Text(task.description)
                                    : null,
                              ),
                            );
                          },
                        ),
                      ],
                      if (selectedTasks.isNotEmpty && selectedNotes.isNotEmpty)
                        const SizedBox(height: AppSpacing.lg),
                      if (selectedNotes.isNotEmpty) ...[
                        Row(
                          children: [
                            const Icon(Icons.note, size: 18, color: AppColors.primary),
                            const SizedBox(width: AppSpacing.xs),
                            Subtitle('Notes (${selectedNotes.length})'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        // Use ListView.builder for better performance
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: selectedNotes.length,
                          itemBuilder: (context, index) {
                            final note = selectedNotes[index];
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
