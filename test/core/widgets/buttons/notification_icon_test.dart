import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_clean_architecture_template/core/widgets/buttons/notification_icon.dart';

void main() {
  testWidgets('NotificationIcon renders the button', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: NotificationIcon())),
    );

    expect(find.byType(NotificationIcon), findsOneWidget);
  });
}
