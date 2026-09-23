import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/domain/entities/task.dart';
import 'package:flutter_clean_architecture_template/domain/repositories/task_repository.dart';
import 'package:flutter_clean_architecture_template/features/tasks/providers/task_data_providers.dart';
import 'package:flutter_clean_architecture_template/features/tasks/task_detail/task_detail_screen.dart';

class _TaskRepository implements TaskRepository {
  @override
  Future<Result<List<Task>, Failure>> getTasks() async => Success([
    Task(
      id: '1',
      title: 'Write tests',
      description: 'Cover the detail screen',
      createdAt: DateTime(2026),
    ),
  ]);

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
  testWidgets('TaskDetailScreen loads the task by id', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taskRepositoryProvider.overrideWithValue(_TaskRepository()),
        ],
        child: const MaterialApp(home: TaskDetailScreen(taskId: '1')),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Task Details'), findsOneWidget);
    expect(find.text('Write tests'), findsOneWidget);
  });
}
