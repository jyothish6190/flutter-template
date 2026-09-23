import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/data/datasources/auth_api.dart';
import 'package:flutter_clean_architecture_template/data/models/user_model.dart';
import 'package:flutter_clean_architecture_template/data/repositories_impl/auth_repo_impl.dart';
import 'package:flutter_clean_architecture_template/domain/entities/user.dart';

class MockAuthApi extends Mock implements AuthApi {}

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthApi api;

  const model = UserModel(
    id: '1',
    email: 'a@b.com',
    createdAt: 1,
    lastLoginAt: 1,
  );

  setUp(() {
    api = MockAuthApi();
    repository = AuthRepositoryImpl(api);
  });

  group('loginWithEmail', () {
    test('returns Success of a User', () async {
      when(
        () => api.loginWithEmail(any(), any()),
      ).thenAnswer((_) async => model);

      final result = await repository.loginWithEmail('a@b.com', 'secret');

      expect(result, isA<Success<User, Failure>>());
      final user = (result as Success<User, Failure>).value;
      expect(user, isA<User>());
      expect(user, isNot(isA<UserModel>()));
      expect(user.email, 'a@b.com');
    });

    test('returns Err when the API throws', () async {
      when(
        () => api.loginWithEmail(any(), any()),
      ).thenThrow(Exception('boom'));

      final result = await repository.loginWithEmail('a@b.com', 'secret');

      expect(result, isA<Err<User, Failure>>());
      final failure = (result as Err<User, Failure>).error;
      expect(failure, isA<ServerFailure>());
      expect(failure.message, 'Unexpected error');
    });
  });
}
