import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/domain/entities/task.dart';
import 'package:flutter_clean_architecture_template/domain/repositories/task_repository.dart';
import 'package:flutter_clean_architecture_template/features/tasks/providers/task_data_providers.dart';
import 'package:flutter_clean_architecture_template/features/tasks/task_list/task_list_screen.dart';

class _EmptyTaskRepository implements TaskRepository {
  @override
  Future<Result<List<Task>, Failure>> getTasks() async =>
      const Success(<Task>[]);

  @override
  Future<Result<Task, Failure>> createTask(
    String title,
    String description, {
    DateTime? dueDate,
  }) async => const Err(ServerFailure());

  @override
  Future<Result<Unit, Failure>> deleteTask(String taskId) async =>
      const Success(unit);

  @override
  Future<Result<Task, Failure>> updateTask(Task task) async => Success(task);
}

void main() {
  testWidgets('TaskListScreen shows the task list', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskRepositoryProvider.overrideWithValue(_EmptyTaskRepository()),
        ],
        child: const MaterialApp(home: TaskListScreen()),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('My Tasks'), findsOneWidget);
  });
}
