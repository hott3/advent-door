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

  group('Winter Craft Advent Design System tokens', () {
    test('lightThemeData matches Stitch light ColorScheme values', () {
      final theme = AdventTheme.lightThemeData();

      expect(theme.brightness, Brightness.light);
      expect(theme.colorScheme.primary, const Color(0xFF004220));
      expect(theme.colorScheme.secondary, const Color(0xFFB6191A));
      expect(theme.colorScheme.surface, const Color(0xFFFCF9F4));
      expect(theme.colorScheme.surfaceContainerLowest, const Color(0xFFFFFFFF));
      expect(theme.colorScheme.outlineVariant, const Color(0xFFC0C9BE));
      expect(theme.adventColors.ornamentGold, const Color(0xFFF59E0B));
      expect(theme.adventSpacing.gutterMd, 12);
      expect(theme.adventRadii.md, 12);
      expect(theme.adventTypography.monoSm.fontFamily, 'Space Mono');
      expect(theme.adventMotion.stateChange, const Duration(milliseconds: 120));
    });

    test('darkThemeData matches Stitch dark ColorScheme values', () {
      final theme = AdventTheme.darkThemeData();

      expect(theme.brightness, Brightness.dark);
      expect(theme.colorScheme.primary, const Color(0xFF6EE7B7));
      expect(theme.colorScheme.secondary, const Color(0xFFFCA5A5));
      expect(theme.colorScheme.surface, const Color(0xFF0D1611));
      expect(theme.colorScheme.surfaceContainerLowest, const Color(0xFF080E0B));
      expect(theme.colorScheme.outlineVariant, const Color(0xFF2F473A));
    });
  });
}
