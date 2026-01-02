class DatabaseService {
  // Singleton pattern
  static final DatabaseService _instance = DatabaseService._internal();
  static DatabaseService get instance => _instance;
  DatabaseService._internal();

  Future<Map<String, dynamic>?> getData(String collection, String id) async {
    // Mock implementation
    await Future.delayed(const Duration(milliseconds: 500));
    return null; 
  }

  Future<void> saveData(String collection, String id, Map<String, dynamic> data) async {
     await Future.delayed(const Duration(milliseconds: 500));
  }
}
