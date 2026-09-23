import 'package:firebase_core/firebase_core.dart';

/// Placeholder until `flutterfire configure` replaces this file.
///
/// Generate one file per flavor so dev crashes and events stay out of prod:
/// `flutterfire configure --out=lib/firebase_options.dart --project=<flavor-project>`
///
/// The generated class must stay named [DefaultFirebaseOptions] and expose
/// [currentPlatform]. Pass `--dart-define=FIREBASE_ENABLED=true` on builds that
/// should send data.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    throw UnsupportedError(
      'Firebase options are not generated. Run flutterfire configure '
      '--out=lib/firebase_options.dart for the active flavor.',
    );
  }
}
