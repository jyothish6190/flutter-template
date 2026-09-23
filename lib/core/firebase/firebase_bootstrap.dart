import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';
import '../config/app_environment.dart';
import '../services/analytics_service.dart';
import '../services/crash_reporter.dart';
import '../services/firebase_analytics_service.dart';
import '../services/firebase_crash_reporter.dart';

class Observability {
  const Observability({required this.crashReporter, required this.analytics});

  final CrashReporter crashReporter;
  final AnalyticsService analytics;
}

/// Installs Crashlytics and Analytics when this flavor build opted in.
/// Otherwise both services stay on their logging implementations, which the
/// app still calls.
Future<Observability> bootstrapObservability(AppEnvironment environment) async {
  if (!environment.firebaseEnabled) {
    return Observability(
      crashReporter: LoggingCrashReporter(),
      analytics: LoggingAnalyticsService(),
    );
  }

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(
      !kDebugMode,
    );
    return Observability(
      crashReporter: FirebaseCrashReporter(),
      analytics: FirebaseAnalyticsService(),
    );
  } catch (error, stack) {
    final crashReporter = LoggingCrashReporter();
    await crashReporter.recordError(
      error,
      stack,
      reason: 'Firebase initialization failed',
    );
    return Observability(
      crashReporter: crashReporter,
      analytics: LoggingAnalyticsService(),
    );
  }
}
