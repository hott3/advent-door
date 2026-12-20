// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';
import '../atoms/day_badge.dart';
import '../atoms/door_frame.dart';
import '../atoms/ornament_bauble.dart';
import '../atoms/ornament_icon.dart';

/// Visual presentation style for [AdventDoorCell].
enum AdventDoorCellVariant {
  /// Legacy/card style door tile (used by existing app tests & wide cards).
  card,

  /// Stitch 1:1 circular Christmas ornament bauble tile (5x5 grid).
  ornament,
}

/// A single day cell in the advent calendar grid.
///
/// Stitch 対応: 1–25 オーナメントグリッドの個別セル（[AdventDoorCellVariant.ornament]）
class AdventDoorCell extends StatelessWidget {
  const AdventDoorCell({
    super.key,
    required this.item,
    this.isSelected = false,
    this.variant = AdventDoorCellVariant.card,
    this.onTap,
  });

  final AdventDoorItem item;
  final bool isSelected;
  final AdventDoorCellVariant variant;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    if (variant == AdventDoorCellVariant.ornament) {
      return _buildOrnamentCell(context);
    }
    return _buildCardCell(context);
  }

  Widget _buildOrnamentCell(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;
    final radii = theme.adventRadii;
    final motion = theme.adventMotion;
    final isDark = theme.brightness == Brightness.dark;

    return Semantics(
      button: onTap != null,
      label: '12月${item.day}日',
      child: AnimatedContainer(
        duration: motion.stateChange,
        curve: motion.stateChangeCurve,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radii.md),
          color: isSelected
              ? (isDark
                  ? colors.ornamentGold.withValues(alpha: 0.14)
                  : colors.accent.withValues(alpha: 0.10))
              : Colors.transparent,
          border: isSelected
              ? Border.all(
                  color: isDark ? colors.ornamentGold : colors.accent,
                  width: 2,
                )
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(radii.md),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(radii.md),
            hoverColor: cs.onSurface.withValues(alpha: 0.05),
            child: Padding(
              padding: const EdgeInsets.all(2),
              child: Center(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final baubleSize =
                        (constraints.biggest.shortestSide * 0.92).clamp(44.0, 68.0);
                    return OrnamentBauble(
                      day: item.day,
                      status: item.status,
                      size: baubleSize,
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardCell(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final isDark = theme.brightness == Brightness.dark;

    final displayLabel = (item.title != null && item.title!.trim().isNotEmpty)
        ? item.title!.trim()
        : (item.url?.trim() ?? '');

    final isOpenedSurfaceDark = item.status.isOpened && !isDark;
    final openedTextColor = isDark ? cs.onPrimaryContainer : cs.onPrimary;

    return DoorFrame(
      isOpen: item.status.isOpened,
      isToday: item.status.isToday,
      isLocked: item.status.isLocked,
      isSelected: isSelected,
      onTap: onTap,
      semanticLabel: '12月${item.day}日',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          DayBadge(
            day: item.day,
            isToday: item.status.isToday,
            isLocked: item.status.isLocked,
            onDarkSurface: isOpenedSurfaceDark,
          ),
          Expanded(
            child: Center(
              child: OrnamentIcon(
                status: item.status,
              ),
            ),
          ),
          if (item.status.isOpened && displayLabel.isNotEmpty)
            Text(
              displayLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: openedTextColor,
              ),
            )
          else if (item.status == AdventDoorStatus.todayUnopened)
            Text(
              '今日を開く',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: cs.secondary,
                fontWeight: FontWeight.w700,
              ),
            )
          else
            SizedBox(height: spacing.xs),
        ],
      ),
    );
  }
}
