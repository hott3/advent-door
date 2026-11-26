import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AdventDoorPlaceholder renders label with AdventTheme', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [AdventTheme.light()]),
        home: const Scaffold(
          body: AdventDoorPlaceholder(label: 'Day 1'),
        ),
      ),
    );

    expect(find.text('Day 1'), findsOneWidget);
  });
}
