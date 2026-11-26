import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'use_cases/atoms_use_cases.dart';
import 'use_cases/features_use_cases.dart';
import 'use_cases/molecules_use_cases.dart';
import 'use_cases/tokens_use_cases.dart';

void main() {
  runApp(const WidgetbookApp());
}

/// Root Widgetbook catalog app for the `design_system` package.
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        buildTokensFolder(),
        WidgetbookFolder(
          name: '02_Components',
          children: [
            buildAtomsFolder(),
            buildMoleculesFolder(),
          ],
        ),
        buildFeaturesFolder(),
      ],
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(
              name: 'Advent Night (Default)',
              data: AdventTheme.themeData(),
            ),
          ],
        ),
        ViewportAddon([
          Viewports.none,
          IosViewports.iPhone13,
          AndroidViewports.samsungGalaxyS20,
          MacosViewports.macbookPro,
        ]),
        TextScaleAddon(
          min: 0.85,
          max: 2.0,
          initialScale: 1.0,
        ),
      ],
    );
  }
}
