/// Abstract local storage. Implementations can use SharedPreferences, SQLite, etc.
abstract class LocalStorage {
  Future<Map<String, dynamic>?> getData(String collection, String id);
  Future<void> saveData(String collection, String id, Map<String, dynamic> data);
}
