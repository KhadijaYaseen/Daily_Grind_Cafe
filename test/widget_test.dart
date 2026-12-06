import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:daily_grind_cafe/screens/new_bill_screen.dart';

void main() {
  testWidgets('NewBillScreen loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: NewBillScreen(),
      ),
    );

    expect(find.text('New Bill'), findsOneWidget);
  });
}
