import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'local_storage.dart';

/// [LocalStorage] backed by [SharedPreferences].
///
/// Each record is a JSON object stored at `collection/id`.
class SharedPreferencesStorage implements LocalStorage {
  SharedPreferencesStorage(this._prefs);

  final SharedPreferences _prefs;

  static String keyFor(String collection, String id) => '$collection/$id';

  @override
  Future<Map<String, dynamic>?> getData(String collection, String id) async {
    final raw = _prefs.getString(keyFor(collection, id));
    if (raw == null) return null;
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) return decoded;
    if (decoded is Map) return Map<String, dynamic>.from(decoded);
    return null;
  }

  @override
  Future<void> saveData(
    String collection,
    String id,
    Map<String, dynamic> data,
  ) async {
    await _prefs.setString(keyFor(collection, id), jsonEncode(data));
  }
}
