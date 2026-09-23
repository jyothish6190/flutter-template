import '../../core/network/network_client.dart';
import '../../core/services/local_storage.dart';
import '../datasources/user_api.dart';
import '../models/user_model.dart';

/// REST implementation of [UserApi]. Uses JSON placeholder (or any REST backend).
class UserRestApi implements UserApi {
  final LocalStorage storage;
  final NetworkClient networkClient;

  UserRestApi(this.storage, this.networkClient);

  @override
  Future<List<UserModel>> fetchUsers({int limit = 10}) async {
    final response = await networkClient.get(
      '/users',
      queryParameters: {'_limit': limit},
    );
    final users =
        (response.data as List)
            .map(
              (item) =>
                  UserModel.fromJson(Map<String, dynamic>.from(item as Map)),
            )
            .toList();
    for (final user in users) {
      await storage.saveData('users', user.id, user.toJson());
    }
    return users;
  }

  @override
  Future<UserModel?> fetchUserById(String userId) async {
    try {
      final response = await networkClient.get('/users/$userId');
      final json = Map<String, dynamic>.from(response.data as Map);
      json.putIfAbsent('id', () => userId);
      final model = UserModel.fromJson(json);
      await storage.saveData('users', userId, model.toJson());
      return model;
    } catch (_) {
      final cached = await storage.getData('users', userId);
      if (cached == null) return null;
      return UserModel.fromJson(cached);
    }
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    await networkClient.post('/users', data: user.toJson());
    await storage.saveData('users', user.id, user.toJson());
    return user;
  }

  @override
  Future<UserModel> updateUser(UserModel user) async {
    await networkClient.put('/users/${user.id}', data: user.toJson());
    await storage.saveData('users', user.id, user.toJson());
    return user;
  }

  @override
  Future<void> deleteUser(String userId) async {
    await networkClient.delete('/users/$userId');
  }
}
