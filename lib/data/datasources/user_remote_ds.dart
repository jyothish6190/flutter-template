import '../../core/services/database_service.dart';
import '../models/user_model.dart';

import '../../core/network/network_client.dart';

class UserRemoteDataSource {
  final DatabaseService database;
  final NetworkClient networkClient;

  UserRemoteDataSource(this.database, this.networkClient);

  Future<List<UserModel>> fetchUsers({int limit = 10}) async {
    final response = await networkClient.get(
      '/users', 
      queryParameters: {'_limit': limit},
    );
    return (response.data as List)
        .map((e) => UserModel.fromJson(e['id'].toString(), e))
        .toList();
  }

  Future<UserModel?> fetchUserById(String userId) async {
    try {
      final response = await networkClient.get('/users/$userId');
      return UserModel.fromJson(userId, response.data);
    } catch (_) {
      // Return null or rethrow depending on requirements
      // For this example, we assume 404 returns null
      return null;
    }
  }

  Future<UserModel> createUser(UserModel user) async {
    final response = await networkClient.post(
      '/users',
      data: user.toJson(),
    );
    // In a real app, the API would return the created object
    // For this example, we just return the input user
    return user;
  }

  Future<UserModel> updateUser(UserModel user) async {
    await networkClient.put(
      '/users/${user.id}',
      data: user.toJson(),
    );
    return user;
  }

  Future<void> deleteUser(String userId) async {
    await networkClient.delete('/users/$userId');
  }

  
}
