import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/config/app_environment.dart';

void main() {
  test('dev, staging, and prod use different API hosts', () {
    final dev = AppEnvironment.resolve(flavorName: 'dev');
    final staging = AppEnvironment.resolve(flavorName: 'staging');
    final prod = AppEnvironment.resolve(flavorName: 'prod');

    expect(dev.flavor, AppFlavor.dev);
    expect(dev.baseUrl, 'https://jsonplaceholder.typicode.com');
    expect(staging.baseUrl, 'https://staging-api.example.com');
    expect(prod.baseUrl, 'https://api.example.com');
    expect(prod.firebaseEnabled, isFalse);
  });

  test('API_BASE_URL overrides the flavor host', () {
    final environment = AppEnvironment.resolve(
      flavorName: 'prod',
      baseUrlOverride: 'https://override.example',
      firebaseEnabled: true,
    );

    expect(environment.baseUrl, 'https://override.example');
    expect(environment.firebaseEnabled, isTrue);
  });

  test('unknown flavor names fall back to dev', () {
    expect(AppEnvironment.resolve(flavorName: 'local').flavor, AppFlavor.dev);
  });
}
