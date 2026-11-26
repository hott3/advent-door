import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

void main() {
  runApp(const WidgetbookApp());
}

/// Root Widgetbook catalog app for the design_system package (Phase 1 skeleton).
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        WidgetbookComponent(
          name: 'AdventDoorPlaceholder',
          useCases: [
            WidgetbookUseCase(
              name: 'default',
              builder: (context) => const Center(
                child: AdventDoorPlaceholder(),
              ),
            ),
          ],
        ),
      ],
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(
              name: 'Light',
              data: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xFFB71C1C),
                ),
                extensions: [AdventTheme.light()],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
