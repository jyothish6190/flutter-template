enum AppFlavor { dev, staging, prod }

/// Build-time environment. Select it with `--dart-define=APP_ENV=dev|staging|prod`
/// and the matching `--flavor` on Android and iOS.
class AppEnvironment {
  const AppEnvironment({
    required this.flavor,
    required this.baseUrl,
    required this.firebaseEnabled,
  });

  final AppFlavor flavor;
  final String baseUrl;

  /// True only when the build passes `--dart-define=FIREBASE_ENABLED=true`
  /// after `flutterfire configure` has replaced `lib/firebase_options.dart`.
  final bool firebaseEnabled;

  static const flavorName = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'dev',
  );
  static const baseUrlOverride = String.fromEnvironment('API_BASE_URL');
  static const firebaseEnabledFlag = bool.fromEnvironment('FIREBASE_ENABLED');

  static AppEnvironment get current => resolve(
    flavorName: flavorName,
    baseUrlOverride: baseUrlOverride,
    firebaseEnabled: firebaseEnabledFlag,
  );

  static AppEnvironment resolve({
    required String flavorName,
    String baseUrlOverride = '',
    bool firebaseEnabled = false,
  }) {
    final flavor = switch (flavorName) {
      'staging' => AppFlavor.staging,
      'prod' || 'production' => AppFlavor.prod,
      _ => AppFlavor.dev,
    };
    final defaultUrl = switch (flavor) {
      AppFlavor.dev => 'https://jsonplaceholder.typicode.com',
      AppFlavor.staging => 'https://staging-api.example.com',
      AppFlavor.prod => 'https://api.example.com',
    };
    return AppEnvironment(
      flavor: flavor,
      baseUrl: baseUrlOverride.isNotEmpty ? baseUrlOverride : defaultUrl,
      firebaseEnabled: firebaseEnabled,
    );
  }
}
