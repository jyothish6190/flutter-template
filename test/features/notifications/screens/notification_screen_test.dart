import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_clean_architecture_template/features/notifications/notification_screen.dart';

void main() {
  testWidgets('NotificationScreen displays notifications', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: NotificationScreen())),
    );

    expect(find.text('Notifications'), findsOneWidget);
  });
}
