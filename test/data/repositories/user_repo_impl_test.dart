import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture_template/core/error/failures.dart';
import 'package:flutter_clean_architecture_template/core/error/result.dart';
import 'package:flutter_clean_architecture_template/data/models/user_model.dart';
import 'package:flutter_clean_architecture_template/data/datasources/user_api.dart';
import 'package:flutter_clean_architecture_template/data/repositories_impl/user_repo_impl.dart';
import 'package:flutter_clean_architecture_template/domain/entities/user.dart';

class MockUserApi extends Mock implements UserApi {}

void main() {
  late UserRepositoryImpl repository;
  late MockUserApi mockUserApi;

  setUp(() {
    mockUserApi = MockUserApi();
    repository = UserRepositoryImpl(mockUserApi);
  });

  group('getUserById', () {
    const tUserId = '123';
    const tUserModel = UserModel(
      id: tUserId,
      email: 'test@test.com',
      createdAt: 1234567890,
      lastLoginAt: 1234567890,
    );
    final tUser = tUserModel.toEntity();

    test(
      'should return Success when the call to remote data source is successful',
      () async {
        when(
          () => mockUserApi.fetchUserById(tUserId),
        ).thenAnswer((_) async => tUserModel);

        final result = await repository.getUserById(tUserId);

        verify(() => mockUserApi.fetchUserById(tUserId));
        expect(result, isA<Success<User?, Failure>>());
        final user = (result as Success<User?, Failure>).value;
        expect(user?.id, equals(tUser.id));
        expect(user?.email, equals(tUser.email));
        expect(user, isA<User>());
        expect(user, isNot(isA<UserModel>()));
      },
    );

    test(
      'should return Success(null) when the remote data source returns null',
      () async {
        when(
          () => mockUserApi.fetchUserById(tUserId),
        ).thenAnswer((_) async => null);

        final result = await repository.getUserById(tUserId);

        verify(() => mockUserApi.fetchUserById(tUserId));
        expect(result, isA<Success<User?, Failure>>());
        expect((result as Success<User?, Failure>).value, isNull);
      },
    );

    test('should return Err when the remote data source throws', () async {
      when(
        () => mockUserApi.fetchUserById(tUserId),
      ).thenThrow(Exception('boom'));

      final result = await repository.getUserById(tUserId);

      expect(result, isA<Err<User?, Failure>>());
      final failure = (result as Err<User?, Failure>).error;
      expect(failure, isA<ServerFailure>());
      expect(failure.message, 'Unexpected error');
    });
  });

  group('login', () {
    test(
      'returns Err with the failure message for rejected credentials',
      () async {
        final result = await repository.login('a@b.com', 'fail');

        expect(result, isA<Err<User, Failure>>());
        expect(
          (result as Err<User, Failure>).error.message,
          'Invalid credentials',
        );
      },
    );
  });
}
