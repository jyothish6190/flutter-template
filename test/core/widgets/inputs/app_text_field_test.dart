import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_clean_architecture_template/core/widgets/inputs/app_text_field.dart';

void main() {
  group('AppTextField', () {
    testWidgets('renders label and handles input', (tester) async {
      final formKey = GlobalKey<FormBuilderState>();
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FormBuilder(
              key: formKey,
              child: const AppTextField(
                name: 'email',
                label: 'Email',
              ),
            ),
          ),
        ),
      );

      expect(find.text('Email'), findsOneWidget);
      
      await tester.enterText(find.byType(FormBuilderTextField), 'test@example.com');
      await tester.pump();
      
      formKey.currentState?.save();
      expect(formKey.currentState?.value['email'], equals('test@example.com'));
    });

    testWidgets('shows validation error', (tester) async {
      final formKey = GlobalKey<FormBuilderState>();
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FormBuilder(
              key: formKey,
              child: AppTextField(
                name: 'email',
                label: 'Email',
                validator: (value) => value == null || value.isEmpty ? 'Required' : null,
              ),
            ),
          ),
        ),
      );

      // Trigger validation
      formKey.currentState?.saveAndValidate();
      await tester.pump();

      expect(find.text('Required'), findsOneWidget);
    });
  });
}
