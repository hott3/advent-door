import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `01_Tokens` catalog directory.
///
/// Stitch Design System (`Winter Craft Advent - Design System`) との対応:
/// - `MaterialColorScheme` ↔ Stitch `colors.light` / `colors.dark` (Material 3 標準層)
/// - `AdventColors` ↔ Stitch `colors` Christmas Motif & Status (独自 ThemeExtension 層)
/// - `Spacing` ↔ Stitch `spacing` (`gutter-xs`〜`gutter-xl`, `section`, `page-margin`)
/// - `Radii` ↔ Stitch `rounded` (`sm`, `DEFAULT`, `md`, `lg`, `full`)
WidgetbookFolder buildTokensFolder() {
  return WidgetbookFolder(
    name: '01_Tokens',
    children: [
      WidgetbookComponent(
        name: 'MaterialColorScheme (M3)',
        useCases: [
          WidgetbookUseCase(
            name: 'm3-color-scheme-palette',
            builder: (context) => const _MaterialColorSchemePreview(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'AdventColors (Extension)',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-colors-palette',
            builder: (context) => const _AdventColorsPreview(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'Spacing',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-spacing-scale',
            builder: (context) => const _SpacingPreview(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'Radii',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-radii-scale',
            builder: (context) => const _RadiiPreview(),
          ),
        ],
      ),
    ],
  );
}

class _MaterialColorSchemePreview extends StatelessWidget {
  const _MaterialColorSchemePreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;

    final entries = <(String, Color, String)>[
      ('primary', cs.primary, '主要アクション・開封済みオーナメント'),
      ('primaryContainer', cs.primaryContainer, 'プライマリ面・ホバー面'),
      ('secondary', cs.secondary, '当日ハイライト・クランベリー強調'),
      ('secondaryContainer', cs.secondaryContainer, '当日バッジ・強調コンテナ'),
      ('tertiary', cs.tertiary, 'キャンドルゴールド・温かみアクセント'),
      ('tertiaryContainer', cs.tertiaryContainer, '補助強調コンテナ'),
      ('surface', cs.surface, 'キャンバス全体背景 (Ivory Snow / Evergreen Night)'),
      ('surfaceContainerLowest', cs.surfaceContainerLowest, '最前面カード面'),
      ('surfaceContainerLow', cs.surfaceContainerLow, '入力欄・凹み面'),
      ('surfaceContainer', cs.surfaceContainer, '標準コンテナ面'),
      ('surfaceContainerHigh', cs.surfaceContainerHigh, 'ロック面・区切り面'),
      ('onSurface', cs.onSurface, '主要テキスト'),
      ('onSurfaceVariant', cs.onSurfaceVariant, '補助テキスト・説明文'),
      ('outline', cs.outline, '控えめな枠線・プレースホルダ'),
      ('outlineVariant', cs.outlineVariant, 'カード境界線 (1px)'),
      ('error', cs.error, 'エラー・削除警告'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Material 3 ColorScheme (${theme.brightness.name.toUpperCase()})',
            style: theme.textTheme.headlineMedium,
          ),
          SizedBox(height: spacing.xs),
          Text(
            'Stitch の colors.light / colors.dark と 1 対 1 で数値照合した Material Library 標準層です。',
            style: theme.textTheme.bodySmall,
          ),
          SizedBox(height: spacing.md),
          Wrap(
            spacing: spacing.gutterMd,
            runSpacing: spacing.gutterMd,
            children: [
              for (final (name, color, description) in entries)
                _ColorSwatchCard(
                  name: name,
                  color: color,
                  description: description,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AdventColorsPreview extends StatelessWidget {
  const _AdventColorsPreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;

    final entries = <(String, Color, String)>[
      ('ornamentGold', colors.ornamentGold, '点灯オーナメント・アクティブリング'),
      ('accent', colors.accent, 'ドットバッジ・キャンドルアクセント'),
      ('appleCrimson', colors.appleCrimson, '王道レッドオーナメント'),
      ('pineNeedle', colors.pineNeedle, 'ツリー・成功ステータス'),
      ('pineFrost', colors.pineFrost, 'ダーク時のエバーグリーン発光'),
      ('hearthBrick', colors.hearthBrick, '暖炉レンガ・温かみアクセント'),
      ('flameAmber', colors.flameAmber, '暖炉の揺らめき'),
      ('successContainer', colors.successContainer, '登録済みステータス背景'),
      ('warningContainer', colors.warningContainer, '注意ステータス背景'),
      ('infoContainer', colors.infoContainer, '情報ステータス背景'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AdventColors (ThemeExtension 独自層)',
            style: theme.textTheme.headlineMedium,
          ),
          SizedBox(height: spacing.xs),
          Text(
            'Material 3 標準ロールに収まらない Christmas Motif 色と WCAG AA Status ペアを保持します。',
            style: theme.textTheme.bodySmall,
          ),
          SizedBox(height: spacing.md),
          Wrap(
            spacing: spacing.gutterMd,
            runSpacing: spacing.gutterMd,
            children: [
              for (final (name, color, description) in entries)
                _ColorSwatchCard(
                  name: name,
                  color: color,
                  description: description,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ColorSwatchCard extends StatelessWidget {
  const _ColorSwatchCard({
    required this.name,
    required this.color,
    required this.description,
  });

  final String name;
  final Color color;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final hex = color
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .substring(2)
        .toUpperCase();

    return Container(
      width: 224,
      padding: EdgeInsets.all(spacing.gutterMd),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(radii.md),
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(radii.base),
              border: Border.all(
                color: cs.outlineVariant.withValues(alpha: 0.6),
              ),
            ),
          ),
          SizedBox(height: spacing.sm),
          Text(
            name,
            style: theme.textTheme.titleSmall,
          ),
          Text(
            '#$hex',
            style: theme.adventTypography.monoSm.copyWith(
              color: cs.primary,
            ),
          ),
          SizedBox(height: spacing.xs),
          Text(
            description,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _SpacingPreview extends StatelessWidget {
  const _SpacingPreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    final entries = <(String, String, double)>[
      ('gutterXs (xs)', 'gutter-xs', spacing.gutterXs),
      ('gutterSm (sm)', 'gutter-sm', spacing.gutterSm),
      ('gutterMd', 'gutter-md', spacing.gutterMd),
      ('gutterLg (md)', 'gutter-lg / page-margin', spacing.gutterLg),
      ('gutterXl (lg)', 'gutter-xl / section', spacing.gutterXl),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Spacing Tokens', style: theme.textTheme.headlineMedium),
          SizedBox(height: spacing.md),
          for (final (flutterName, stitchName, value) in entries) ...[
            Container(
              padding: EdgeInsets.all(spacing.gutterMd),
              decoration: BoxDecoration(
                color: cs.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(radii.md),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 220,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(flutterName, style: theme.textTheme.labelLarge),
                        Text(
                          'Stitch: $stitchName (${value.toInt()}px)',
                          style: theme.adventTypography.monoSm.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: spacing.md),
                  Container(
                    width: value * 4,
                    height: 18,
                    decoration: BoxDecoration(
                      color: cs.primary,
                      borderRadius: BorderRadius.circular(radii.full),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: spacing.sm),
          ],
        ],
      ),
    );
  }
}

class _RadiiPreview extends StatelessWidget {
  const _RadiiPreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    final entries = <(String, String, double, String)>[
      ('sm', 'rounded-sm', radii.sm, '微小要素'),
      ('base', 'rounded (DEFAULT)', radii.base, '入力欄 (Input Field)'),
      ('md (card)', 'rounded-md', radii.md, 'カード・ボタン・ダイアログ'),
      ('lg (door)', 'rounded-lg', radii.lg, '大きめカード・コンテナ'),
      ('full (badge)', 'rounded-full', radii.full, 'オーナメント・ピルバッジ'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Wrap(
        spacing: spacing.gutterMd,
        runSpacing: spacing.gutterMd,
        children: [
          for (final (flutterName, stitchName, radius, description) in entries)
            Container(
              width: 220,
              height: 120,
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                color: cs.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(radius > 60 ? 60 : radius),
                border: Border.all(
                  color: cs.primary,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(flutterName, style: theme.textTheme.titleSmall),
                  Text(
                    '$stitchName (${radius.toInt()}px)',
                    style: theme.adventTypography.monoSm.copyWith(
                      color: cs.primary,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                  Text(description, style: theme.textTheme.bodySmall),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
