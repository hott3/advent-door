// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../components/molecules/advent_door_cell.dart';
import '../components/molecules/day_inspector_card.dart';
import '../components/molecules/entry_dialog.dart';
import '../models/advent_door_ui_state.dart';
import '../theme/advent_theme.dart';

/// Pure UI view rendering the 25-day responsive advent calendar grid, progress
/// header, optional inline [DayInspectorCard], and share action.
///
/// Stitch 対応:
/// - `selectedItem != null`（Stitch 1:1 モード）:
///   `screen_light.html` (`アドベントカレンダー お気に入り記事登録` Light) /
///   `screen_dark.html` (`アドベントカレンダー お気に入り記事登録（ダーク）` Dark)
///   の背景ボケ光・ヘッダー・インライン Inspector カード・5 列オーナメントグリッドを描画
/// - `selectedItem == null`（既存アプリ互換モード）:
///   現行 `apps/app` の進捗バー＋カード型グリッド＋シェア導線を維持
class AdventCalendarView extends StatelessWidget {
  const AdventCalendarView({
    super.key,
    required this.items,
    required this.openedCount,
    this.totalCount = 25,
    this.selectedItem,
    this.onDoorTap,
    this.onShareTap,
    this.onSaveSelected,
    this.onEditSelected,
    this.onOpenSelected,
    this.headerTrailing,
  });

  final List<AdventDoorItem> items;
  final int openedCount;
  final int totalCount;
  final AdventDoorItem? selectedItem;
  final ValueChanged<AdventDoorItem>? onDoorTap;
  final VoidCallback? onShareTap;
  final EntrySaveCallback? onSaveSelected;
  final VoidCallback? onEditSelected;
  final VoidCallback? onOpenSelected;
  final Widget? headerTrailing;

  @override
  Widget build(BuildContext context) {
    if (selectedItem != null) {
      return _buildStitchOrnamentLayout(context, selectedItem!);
    }
    return _buildLegacyCardLayout(context);
  }

  Widget _buildStitchOrnamentLayout(
    BuildContext context,
    AdventDoorItem activeItem,
  ) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: cs.surface,
      body: Stack(
        children: [
          // Subtle Hearth & Winter Bokeh Atmosphere (Stitch 1:1)
          Positioned(
            top: -48,
            right: -48,
            child: IgnorePointer(
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      (isDark
                              ? colors.ornamentGold
                              : const Color(0xFFBAE6FD))
                          .withValues(alpha: isDark ? 0.16 : 0.35),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 48,
            left: -48,
            child: IgnorePointer(
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      (isDark ? colors.flameAmber : const Color(0xFFFBBF24))
                          .withValues(alpha: isDark ? 0.14 : 0.22),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        spacing.pageMargin,
                        spacing.gutterLg,
                        spacing.pageMargin,
                        spacing.gutterMd,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Header: Tree Icon + Title + Star Progress Pill
                            Row(
                              children: [
                                Icon(
                                  Icons.park_rounded,
                                  color: cs.primary,
                                  size: 24,
                                ),
                                SizedBox(width: spacing.xs),
                                Expanded(
                                  child: Text(
                                    'アドベントカレンダー',
                                    style:
                                        theme.adventTypography.displayMdMobile,
                                  ),
                                ),
                                if (headerTrailing != null) headerTrailing!,
                                if (onShareTap != null)
                                  IconButton(
                                    onPressed: onShareTap,
                                    tooltip: 'シェア',
                                    icon: Icon(
                                      Icons.ios_share_rounded,
                                      size: 20,
                                      color: cs.onSurfaceVariant,
                                    ),
                                  ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: spacing.sm,
                                    vertical: spacing.xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? Colors.white.withValues(alpha: 0.08)
                                        : cs.surfaceContainerHigh,
                                    borderRadius:
                                        BorderRadius.circular(radii.full),
                                    border: isDark
                                        ? Border.all(
                                            color: Colors.white
                                                .withValues(alpha: 0.12),
                                          )
                                        : null,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.star_rounded,
                                        size: 14,
                                        color: isDark
                                            ? colors.ornamentGold
                                            : colors.accent,
                                      ),
                                      SizedBox(width: spacing.xs),
                                      Text(
                                        '$openedCount / $totalCount',
                                        style: theme.adventTypography.monoSm,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing.section),
                            // Active Day Inspector / Registration Card
                            DayInspectorCard(
                              item: activeItem,
                              onSave: onSaveSelected,
                              onEditTap: onEditSelected,
                              onOpenArticleTap: onOpenSelected,
                            ),
                            SizedBox(height: spacing.section),
                            // Month Section Header
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.calendar_month_rounded,
                                      size: 20,
                                      color: isDark
                                          ? colors.ornamentGold
                                          : cs.secondary,
                                    ),
                                    SizedBox(width: spacing.xs),
                                    Text(
                                      '12月',
                                      style: theme.textTheme.headlineMedium,
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.star_rounded,
                                      size: 14,
                                      color: isDark
                                          ? colors.ornamentGold
                                          : colors.accent,
                                    ),
                                    SizedBox(width: spacing.xs),
                                    Text(
                                      '登録済み',
                                      style: theme.textTheme.labelSmall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 5-Column Advent Calendar Ornament Grid
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        spacing.pageMargin,
                        0,
                        spacing.pageMargin,
                        spacing.section,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          crossAxisSpacing: spacing.gutterSm,
                          mainAxisSpacing: spacing.gutterMd,
                          childAspectRatio: 0.96,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = items[index];
                            final isSelected =
                                activeItem.dateKey == item.dateKey;
                            return AdventDoorCell(
                              item: item,
                              isSelected: isSelected,
                              variant: AdventDoorCellVariant.ornament,
                              onTap: onDoorTap != null
                                  ? () => onDoorTap!(item)
                                  : null,
                            );
                          },
                          childCount: items.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegacyCardLayout(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final progress =
        totalCount > 0 ? (openedCount / totalCount).clamp(0.0, 1.0) : 0.0;

    return Scaffold(
      backgroundColor: cs.surface,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 800
                ? 5
                : (constraints.maxWidth >= 520 ? 4 : 3);
            final childAspectRatio = constraints.maxWidth >= 800 ? 1.15 : 0.95;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        spacing.pageMargin,
                        spacing.pageMargin,
                        spacing.pageMargin,
                        spacing.gutterMd,
                      ),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.park_rounded,
                                  color: cs.primary,
                                  size: 28,
                                ),
                                SizedBox(width: spacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Advent Door',
                                        style: theme.textTheme.headlineMedium,
                                      ),
                                      SizedBox(height: spacing.xs),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: spacing.sm,
                                          vertical: spacing.xs / 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.surfaceVariant,
                                          borderRadius: BorderRadius.circular(
                                            radii.full,
                                          ),
                                        ),
                                        child: Text(
                                          '$openedCount / $totalCount 日オープン',
                                          style: theme.adventTypography.monoSm
                                              .copyWith(
                                            color: cs.onSurfaceVariant,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (headerTrailing != null) ...[
                                  headerTrailing!,
                                  SizedBox(width: spacing.sm),
                                ],
                                FilledButton.icon(
                                  onPressed: onShareTap,
                                  icon: const Icon(
                                    Icons.ios_share_rounded,
                                    size: 18,
                                  ),
                                  label: const Text('シェア'),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing.gutterMd),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(radii.full),
                              child: LinearProgressIndicator(
                                value: progress,
                                minHeight: 6,
                                backgroundColor: cs.surfaceContainerHigh,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  colors.ornamentGold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        spacing.pageMargin,
                        0,
                        spacing.pageMargin,
                        spacing.section,
                      ),
                      sliver: SliverGrid(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: spacing.gutterSm,
                          mainAxisSpacing: spacing.gutterSm,
                          childAspectRatio: childAspectRatio,
                        ),
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = items[index];
                            return AdventDoorCell(
                              item: item,
                              onTap: onDoorTap != null
                                  ? () => onDoorTap!(item)
                                  : null,
                            );
                          },
                          childCount: items.length,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
