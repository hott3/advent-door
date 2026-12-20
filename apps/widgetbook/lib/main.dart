import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'use_cases/atoms_use_cases.dart';
import 'use_cases/features_use_cases.dart';
import 'use_cases/molecules_use_cases.dart';
import 'use_cases/styles_use_cases.dart';
import 'use_cases/tokens_use_cases.dart';

void main() {
  runApp(const WidgetbookApp());
}

/// Root Widgetbook catalog app for the `design_system` package.
///
/// 4 層構造（デザイン 4 層と 1 対 1 対応）:
/// 1. `01_Tokens`: Material 3 ColorScheme / AdventColors / Spacing / Radii
/// 2. `02_Styles`: Typography / Motion
/// 3. `03_Components`: Atoms / Molecules
/// 4. `04_Features`: 画面単位の Pure View
class WidgetbookApp extends StatelessWidget {
  const WidgetbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: [
        buildTokensFolder(),
        buildStylesFolder(),
        WidgetbookFolder(
          name: '03_Components',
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
              name: 'Winter Craft Light (Ivory Snow)',
              data: AdventTheme.lightThemeData(),
            ),
            WidgetbookTheme(
              name: 'Winter Craft Dark (Evergreen Night)',
              data: AdventTheme.darkThemeData(),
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
