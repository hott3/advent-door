// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../theme/advent_theme.dart';

/// Two-way share sheet for copying all 25 days as Markdown or posting today's
/// entry to X.
class ShareSheet extends StatelessWidget {
  const ShareSheet({
    super.key,
    required this.openedCount,
    this.totalCount = 25,
    this.onCopyMarkdown,
    this.onShareTodayToX,
    this.canShareTodayToX = true,
  });

  final int openedCount;
  final int totalCount;
  final VoidCallback? onCopyMarkdown;
  final VoidCallback? onShareTodayToX;
  final bool canShareTodayToX;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    return Material(
      color: colors.doorClosedSurface,
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(radii.card),
      ),
      child: Padding(
        padding: EdgeInsets.all(spacing.lg),
        child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                '記録をシェア',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                '$openedCount / $totalCount 日オープン',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.ornamentGlow,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: spacing.md),
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: spacing.sm),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radii.door),
            ),
            leading: Icon(
              Icons.copy_all_rounded,
              color: colors.ornamentGlow,
            ),
            title: Text(
              'Markdownをクリップボードにコピー',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              '25日分のまとめをコピーします',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
            onTap: onCopyMarkdown,
          ),
          SizedBox(height: spacing.xs),
          ListTile(
            enabled: canShareTodayToX,
            contentPadding: EdgeInsets.symmetric(horizontal: spacing.sm),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(radii.door),
            ),
            leading: Icon(
              Icons.share_rounded,
              color: canShareTodayToX
                  ? colors.ornamentGlow
                  : colors.ornamentMuted,
            ),
            title: Text(
              '今日の記録をXに投稿',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: canShareTodayToX ? colors.textPrimary : colors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              canShareTodayToX
                  ? '#AdventDoor を付けて投稿します'
                  : '今日の扉を登録すると投稿できます',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.textMuted,
              ),
            ),
            onTap: canShareTodayToX ? onShareTodayToX : null,
          ),
        ],
      ),
      ),
    );
  }
}
