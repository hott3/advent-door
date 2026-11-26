import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `01_Tokens` catalog directory.
WidgetbookFolder buildTokensFolder() {
  return WidgetbookFolder(
    name: '01_Tokens',
    children: [
      WidgetbookComponent(
        name: 'Colors',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-colors-palette',
            builder: (context) => const _ColorsPreview(),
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

class _ColorsPreview extends StatelessWidget {
  const _ColorsPreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;

    final entries = <(String, Color, String)>[
      ('canvasBackground', colors.canvasBackground, '全体背景（ナイトネイビー）'),
      ('doorClosedSurface', colors.doorClosedSurface, '通常扉・ダイアログ面'),
      ('doorTodayHighlight', colors.doorTodayHighlight, '当日扉・TODAYピル強調'),
      ('doorOpenedSurface', colors.doorOpenedSurface, '開封済み扉（フォレストグリーン）'),
      ('doorLockedSurface', colors.doorLockedSurface, 'ロック済み未来日扉'),
      ('ornamentGlow', colors.ornamentGlow, '点灯オーナメント・進捗バー'),
      ('ornamentMuted', colors.ornamentMuted, '未登録・ロックアイコン'),
      ('textPrimary', colors.textPrimary, '主要テキスト（スノーホワイト）'),
      ('textMuted', colors.textMuted, '補助テキスト・説明文'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Wrap(
        spacing: spacing.md,
        runSpacing: spacing.md,
        children: [
          for (final (name, color, description) in entries)
            _ColorSwatchCard(
              name: name,
              color: color,
              description: description,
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
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final hex = color
        .toARGB32()
        .toRadixString(16)
        .padLeft(8, '0')
        .toUpperCase();

    return Container(
      width: 240,
      padding: EdgeInsets.all(spacing.md),
      decoration: BoxDecoration(
        color: colors.doorClosedSurface,
        borderRadius: BorderRadius.circular(radii.door),
        border: Border.all(
          color: colors.ornamentMuted.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 56,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(radii.door / 2),
              border: Border.all(
                color: colors.textPrimary.withValues(alpha: 0.2),
              ),
            ),
          ),
          SizedBox(height: spacing.sm),
          Text(
            name,
            style: theme.textTheme.titleSmall?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            '#$hex',
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.ornamentGlow,
              fontFamily: 'monospace',
            ),
          ),
          SizedBox(height: spacing.xs),
          Text(
            description,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.textMuted,
            ),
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
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    final entries = <(String, double)>[
      ('xs', spacing.xs),
      ('sm', spacing.sm),
      ('md', spacing.md),
      ('lg', spacing.lg),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (name, value) in entries) ...[
            Container(
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                color: colors.doorClosedSurface,
                borderRadius: BorderRadius.circular(radii.door),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 80,
                    child: Text(
                      '$name (${value.toInt()}px)',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(width: spacing.md),
                  Container(
                    width: value * 4,
                    height: 20,
                    decoration: BoxDecoration(
                      color: colors.ornamentGlow,
                      borderRadius: BorderRadius.circular(radii.badge),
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
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    final entries = <(String, double, String)>[
      ('door', radii.door, '扉セル・リストタイル'),
      ('card', radii.card, 'ダイアログ・シェアシート'),
      ('badge', radii.badge, 'TODAYピル・進捗バー'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Wrap(
        spacing: spacing.md,
        runSpacing: spacing.md,
        children: [
          for (final (name, radius, description) in entries)
            Container(
              width: 200,
              height: 120,
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                color: colors.doorClosedSurface,
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(
                  color: colors.ornamentGlow,
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '$name (${radius.toInt()}px)',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: spacing.xs),
                  Text(
                    description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
