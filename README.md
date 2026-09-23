# flutter_clean_architecture_template

Clean Architecture starter: Riverpod, go_router, a `Result` error type, and one login flow other features can copy.

## Run a flavor

Android and iOS flavors are `dev`, `staging`, and `prod`. Pass the same name as `APP_ENV` so the Dart API host matches the flavor you launch. Android also uses a distinct application id per flavor. The iOS schemes let `--flavor` resolve; separate iOS bundle ids still need Xcode build configurations before `flutterfire configure` can target three apps.

```bash
flutter run --flavor dev --dart-define=APP_ENV=dev
flutter run --flavor staging --dart-define=APP_ENV=staging
flutter run --flavor prod --dart-define=APP_ENV=prod
```

Override the host without editing source:

```bash
flutter run --flavor dev --dart-define=APP_ENV=dev --dart-define=API_BASE_URL=https://localhost:8080
```

Android application ids:

- dev: `com.example.flutter_clean_architecture_template.dev`
- staging: `com.example.flutter_clean_architecture_template.staging`
- prod: `com.example.flutter_clean_architecture_template`

Desktop and web ignore `--flavor` and use `APP_ENV` (default `dev`).

## Firebase Crashlytics and Analytics

Both are called on every build. Without configuration they log locally. They send to Firebase only after you generate options and opt in, so dev data does not land in prod.

1. Install the CLI: `dart pub global activate flutterfire_cli`
2. For each flavor, point `flutterfire configure` at that flavor's Firebase project and Android application id, and replace `lib/firebase_options.dart`.
3. Run with `--dart-define=FIREBASE_ENABLED=true`.

Crashlytics collection is off in debug. `AppLogger.error` forwards `ServerFailure` and unexpected errors to Crashlytics. `NetworkFailure` and `CacheFailure` stay on the device. Login success and failure go through `AnalyticsService`, and `go_router` sends screen views through the same service.

## Optional modules

Add these only when a feature calls them. Declared-but-unused packages are already a problem in this repo (`package_info_plus`, `device_info_plus`); do not add another one that nothing imports.

- **Image caching** (`cached_network_image`): add when a screen loads a remote image. The current demo does not.
- **Offline detection and retry** (`connectivity_plus`, Dio retry): add when a flavor talks to a real API and you need backoff on top of `NetworkClient`.
- **Auth session**: token storage and an auth interceptor are still open. `NetworkClient` has the interceptor slot. Do that before treating login as production auth.

## Codegen

```bash
dart run build_runner build --delete-conflicting-outputs
```
