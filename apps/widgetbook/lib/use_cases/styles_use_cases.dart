import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `02_Styles` catalog directory.
///
/// Stitch Design System (`Winter Craft Advent - Design System`) との対応:
/// - `Typography` ↔ Stitch `typography` (11 スタイル: M3 `TextTheme` + `AdventTypography`)
/// - `Motion` ↔ Stitch `motion` (`state-change` 〜 `snow-drift`)
WidgetbookFolder buildStylesFolder() {
  return WidgetbookFolder(
    name: '02_Styles',
    children: [
      WidgetbookComponent(
        name: 'Typography',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-typography-scale',
            builder: (context) => const _TypographyPreview(),
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'Motion',
        useCases: [
          WidgetbookUseCase(
            name: 'advent-motion-durations',
            builder: (context) => const _MotionPreview(),
          ),
        ],
      ),
    ],
  );
}

class _TypographyPreview extends StatelessWidget {
  const _TypographyPreview();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final tt = theme.textTheme;
    final custom = theme.adventTypography;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    final styles = <(String, String, TextStyle?, String)>[
      ('display-md', 'textTheme.displayMedium', tt.displayMedium, 'アドベントカレンダー'),
      (
        'display-md-mobile',
        'adventTypography.displayMdMobile',
        custom.displayMdMobile,
        'アドベントカレンダー',
      ),
      ('headline-lg', 'textTheme.headlineLarge', tt.headlineLarge, '12月5日のお気に入り'),
      ('headline-md', 'textTheme.headlineMedium', tt.headlineMedium, '今日のお気に入り'),
      ('title-md', 'textTheme.titleMedium', tt.titleMedium, 'CSS Subgridで揃えるカード設計'),
      (
        'body-md',
        'textTheme.bodyMedium',
        tt.bodyMedium,
        '今日読んだ中でいちばん心に残った記事のURLを登録しましょう。',
      ),
      (
        'body-sm',
        'textTheme.bodySmall',
        tt.bodySmall,
        'Zenn・Qiita・個人ブログなどの記事URLを貼り付け',
      ),
      ('label-lg', 'textTheme.labelLarge', tt.labelLarge, 'この日の記事を登録する'),
      ('label-sm', 'textTheme.labelSmall', tt.labelSmall, '今日・未登録'),
      ('mono-lg', 'adventTypography.monoLg', custom.monoLg, 'DAY 05 / 25'),
      ('mono-sm', 'adventTypography.monoSm', custom.monoSm, '4 / 25'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Typography Styles (11 階層)', style: tt.headlineMedium),
          SizedBox(height: spacing.xs),
          Text(
            'Zen Maru Gothic（見出し）/ Noto Sans JP（本文）/ Space Mono（数値・日付）の対応一覧です。',
            style: tt.bodySmall,
          ),
          SizedBox(height: spacing.md),
          for (final (stitchName, flutterSlot, style, sample) in styles) ...[
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(spacing.gutterMd),
              decoration: BoxDecoration(
                color: cs.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(radii.md),
                border: Border.all(color: cs.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        stitchName,
                        style: custom.monoSm.copyWith(color: cs.primary),
                      ),
                      SizedBox(width: spacing.sm),
                      Text(
                        '→ $flutterSlot',
                        style: tt.labelSmall,
                      ),
                    ],
                  ),
                  SizedBox(height: spacing.xs),
                  Text(sample, style: style),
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

class _MotionPreview extends StatefulWidget {
  const _MotionPreview();

  @override
  State<_MotionPreview> createState() => _MotionPreviewState();
}

class _MotionPreviewState extends State<_MotionPreview> {
  bool _toggled = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final motion = theme.adventMotion;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    final items = <(String, Duration, Curve, String)>[
      ('state-change', motion.stateChange, motion.stateChangeCurve, '押下・ホバー反応'),
      ('surface-enter', motion.surfaceEnter, motion.surfaceEnterCurve, 'カード切替・出現'),
      ('flame-flicker', motion.flameFlicker, motion.ambientCurve, '暖炉の揺らめき'),
      ('ember-pulse', motion.emberPulse, motion.ambientCurve, '熾火の脈動'),
      ('ornament-shimmer', motion.ornamentShimmer, motion.ambientCurve, 'オーナメントの輝き'),
      ('snow-drift', motion.snowDrift, Curves.linear, '雪の降下'),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Motion Tokens', style: theme.textTheme.headlineMedium),
              ),
              FilledButton(
                onPressed: () => setState(() => _toggled = !_toggled),
                child: const Text('動きを試す'),
              ),
            ],
          ),
          SizedBox(height: spacing.md),
          for (final (name, duration, curve, usage) in items) ...[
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
                    width: 210,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: theme.textTheme.labelLarge),
                        Text(
                          '${duration.inMilliseconds}ms · $usage',
                          style: theme.adventTypography.monoSm.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: AnimatedAlign(
                      duration: duration,
                      curve: curve,
                      alignment:
                          _toggled ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: cs.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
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
