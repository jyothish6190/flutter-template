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
    return (response.data as List)
        .map((e) => UserModel.fromJson(e['id'].toString(), e))
        .toList();
  }

  @override
  Future<UserModel?> fetchUserById(String userId) async {
    try {
      final response = await networkClient.get('/users/$userId');
      return UserModel.fromJson(userId, response.data);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    await networkClient.post(
      '/users',
      data: user.toJson(),
    );
    return user;
  }

  @override
  Future<UserModel> updateUser(UserModel user) async {
    await networkClient.put(
      '/users/${user.id}',
      data: user.toJson(),
    );
    return user;
  }

  @override
  Future<void> deleteUser(String userId) async {
    await networkClient.delete('/users/$userId');
  }
}
