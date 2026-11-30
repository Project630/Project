import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';

import 'package:masar/singin1/singin1_widget.dart';

void main() {

  testWidgets('Sign In functional test',

      (WidgetTester tester) async {

    await tester.binding.setSurfaceSize(const Size(800, 1000));

    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(

      const MaterialApp(

        home: Singin1Widget(),

      ),

    );

    await tester.pumpAndSettle();

    final email = find.byType(EditableText).at(0);

    final password = find.byType(EditableText).at(1);

    await tester.enterText(email, 'test@example.com');

    await tester.enterText(password, 'Test123');

    expect(tester.widget<EditableText>(email).controller.text,

        'test@example.com');

    expect(tester.widget<EditableText>(password).controller.text,

        'Test123');

    expect(tester.widget<EditableText>(password).obscureText,

        isTrue);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));

    await tester.pumpAndSettle();

    expect(tester.widget<EditableText>(password).obscureText,

        isFalse);

    await tester.tap(find.byIcon(Icons.visibility_outlined));

    await tester.pumpAndSettle();

    expect(tester.widget<EditableText>(password).obscureText,

        isTrue);

  });

}
