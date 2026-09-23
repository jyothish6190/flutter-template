import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_clean_architecture_template/features/settings/settings_screen.dart';

void main() {
  testWidgets('SettingsScreen displays settings', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: SettingsScreen())),
    );

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Push Notifications'), findsOneWidget);
  });
}
