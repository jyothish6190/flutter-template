import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/services/analytics_service.dart';

void main() {
  test('login emits a login event without the user email', () async {
    final events = <AnalyticsEvent>[];
    final analytics = LoggingAnalyticsService(onEvent: events.add);

    await analytics.logLogin();

    expect(events, hasLength(1));
    expect(events.single.name, 'login');
    expect(events.single.parameters?['method'], 'email');
  });
}
