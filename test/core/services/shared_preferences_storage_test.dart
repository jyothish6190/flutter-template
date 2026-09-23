import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_clean_architecture_template/core/services/shared_preferences_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('round-trips a record by collection and id', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = SharedPreferencesStorage(
      await SharedPreferences.getInstance(),
    );

    expect(await storage.getData('users', '1'), isNull);

    await storage.saveData('users', '1', {
      'id': '1',
      'email': 'ada@example.com',
    });

    expect(await storage.getData('users', '1'), {
      'id': '1',
      'email': 'ada@example.com',
    });
    expect(await storage.getData('users', '2'), isNull);
  });
}
