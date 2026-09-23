import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/data/datasources/task_api.dart';
import 'package:flutter_clean_architecture_template/data/models/task_model.dart';
import 'package:flutter_clean_architecture_template/data/repositories_impl/task_repo_impl.dart';
import 'package:flutter_clean_architecture_template/domain/entities/task.dart';

class MockTaskApi extends Mock implements TaskApi {}

void main() {
  late TaskRepositoryImpl repository;
  late MockTaskApi api;

  const model = TaskModel(
    id: '1',
    title: 'Write tests',
    description: 'Cover success and error',
    createdAt: 1,
  );

  setUp(() {
    api = MockTaskApi();
    repository = TaskRepositoryImpl(api);
  });

  group('getTasks', () {
    test('returns Success of Task entities', () async {
      when(() => api.fetchTasks()).thenAnswer((_) async => [model]);

      final result = await repository.getTasks();

      expect(result, isA<Success<List<Task>, Failure>>());
      final tasks = (result as Success<List<Task>, Failure>).value;
      expect(tasks, hasLength(1));
      expect(tasks.single, isA<Task>());
      expect(tasks.single, isNot(isA<TaskModel>()));
      expect(tasks.single.id, '1');
    });

    test('returns Err when the API throws', () async {
      when(() => api.fetchTasks()).thenThrow(Exception('boom'));

      final result = await repository.getTasks();

      expect(result, isA<Err<List<Task>, Failure>>());
      final failure = (result as Err<List<Task>, Failure>).error;
      expect(failure, isA<ServerFailure>());
      expect(failure.message, 'Unexpected error');
    });
  });
}
