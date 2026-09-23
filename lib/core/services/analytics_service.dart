import 'package:flutter/widgets.dart';

/// Product analytics. Logging by default; Firebase Analytics when that build
/// has Firebase enabled. Registered only through Riverpod so tests can replace it.
abstract class AnalyticsService {
  NavigatorObserver get routeObserver;

  Future<void> logLogin({String method = 'email'});

  Future<void> logSignUp({String method = 'email'});

  Future<void> logEvent(String name, {Map<String, Object>? parameters});
}

class AnalyticsEvent {
  const AnalyticsEvent(this.name, [this.parameters]);

  final String name;
  final Map<String, Object>? parameters;
}

class LoggingAnalyticsService implements AnalyticsService {
  LoggingAnalyticsService({this.onEvent}) {
    routeObserver = ScreenViewObserver((name) {
      logEvent('screen_view', parameters: {'screen_name': name});
    });
  }

  final void Function(AnalyticsEvent event)? onEvent;

  @override
  late final NavigatorObserver routeObserver;

  @override
  Future<void> logLogin({String method = 'email'}) {
    return logEvent('login', parameters: {'method': method});
  }

  @override
  Future<void> logSignUp({String method = 'email'}) {
    return logEvent('sign_up', parameters: {'method': method});
  }

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {
    final event = AnalyticsEvent(name, parameters);
    onEvent?.call(event);
    // ignore: avoid_print
    print('analytics: $name ${parameters ?? {}}');
  }
}

class ScreenViewObserver extends NavigatorObserver {
  ScreenViewObserver(this.onScreen);

  final void Function(String screenName) onScreen;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final name = route.settings.name;
    if (name != null && name.isNotEmpty) onScreen(name);
  }
}
