import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/app_environment.dart';
import 'core/design_system/design_system.dart';
import 'core/firebase/firebase_bootstrap.dart';
import 'core/providers/core_providers.dart';
import 'core/router/router_provider.dart';
import 'core/services/analytics_service.dart';
import 'core/services/crash_reporter.dart';

Future<void> main() async {
  final environment = AppEnvironment.current;
  var observability = Observability(
    crashReporter: LoggingCrashReporter(),
    analytics: LoggingAnalyticsService(),
  );

  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      observability = await bootstrapObservability(environment);

      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        observability.crashReporter.recordError(
          details.exception,
          details.stack,
          reason: details.context?.toDescription(),
          fatal: true,
        );
      };
      PlatformDispatcher.instance.onError = (error, stack) {
        observability.crashReporter.recordError(error, stack, fatal: true);
        return true;
      };

      final preferences = await SharedPreferences.getInstance();
      runApp(
        ProviderScope(
          overrides: [
            appEnvironmentProvider.overrideWithValue(environment),
            sharedPreferencesProvider.overrideWithValue(preferences),
            crashReporterProvider.overrideWithValue(
              observability.crashReporter,
            ),
            analyticsProvider.overrideWithValue(observability.analytics),
          ],
          child: const MyApp(),
        ),
      );
    },
    (error, stack) {
      observability.crashReporter.recordError(error, stack, fatal: true);
    },
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Flutter Template',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: ref.watch(goRouterProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
