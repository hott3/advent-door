// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';
import '../atoms/day_badge.dart';
import '../atoms/door_frame.dart';
import '../atoms/ornament_icon.dart';

/// A single day cell in the advent calendar grid combining [DoorFrame],
/// [DayBadge], and [OrnamentIcon].
class AdventDoorCell extends StatelessWidget {
  const AdventDoorCell({
    super.key,
    required this.item,
    this.onTap,
  });

  final AdventDoorItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;

    final displayLabel = (item.title != null && item.title!.trim().isNotEmpty)
        ? item.title!.trim()
        : (item.url?.trim() ?? '');

    return DoorFrame(
      isOpen: item.status.isOpened,
      isToday: item.status.isToday,
      isLocked: item.status.isLocked,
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
                color: colors.textPrimary,
              ),
            )
          else if (item.status == AdventDoorStatus.todayUnopened)
            Text(
              '今日を開く',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.ornamentGlow,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            SizedBox(height: spacing.xs),
        ],
      ),
    );
  }
}
