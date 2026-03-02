import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture_template/domain/entities/user.dart';
import 'package:flutter_clean_architecture_template/data/models/user_model.dart';
import 'package:flutter_clean_architecture_template/data/datasources/user_api.dart';
import 'package:flutter_clean_architecture_template/data/repositories_impl/user_repo_impl.dart';

class MockUserApi extends Mock implements UserApi {}
class MockUser extends Mock implements User {}

void main() {
  late UserRepositoryImpl repository;
  late MockUserApi mockUserApi;

  setUp(() {
    mockUserApi = MockUserApi();
    repository = UserRepositoryImpl(mockUserApi);
  });

  group('getUserById', () {
    const tUserId = '123';
    final tUserModel = UserModel(
      id: tUserId,
      email: 'test@test.com',
      createdAt: 1234567890,
      lastLoginAt: 1234567890,
    );
    final tUser = tUserModel.toEntity();

    test(
      'should return user when the call to remote data source is successful',
      () async {
        // Arrange
        when(() => mockUserApi.fetchUserById(tUserId))
            .thenAnswer((_) async => tUserModel);

        // Act
        final result = await repository.getUserById(tUserId);

        // Assert
        verify(() => mockUserApi.fetchUserById(tUserId));
        expect(result?.id, equals(tUser.id));
        expect(result?.email, equals(tUser.email));
      },
    );

    test(
      'should return null when the call to remote data source returns null',
      () async {
        // Arrange
        when(() => mockUserApi.fetchUserById(tUserId))
            .thenAnswer((_) async => null);

        // Act
        final result = await repository.getUserById(tUserId);

        // Assert
        verify(() => mockUserApi.fetchUserById(tUserId));
        expect(result, isNull);
      },
    );
  });
}
