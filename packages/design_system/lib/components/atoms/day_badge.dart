// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../theme/advent_theme.dart';

/// Displays the calendar day number (1-25) and an optional TODAY pill badge.
class DayBadge extends StatelessWidget {
  const DayBadge({
    super.key,
    required this.day,
    this.isToday = false,
    this.isLocked = false,
  });

  final int day;
  final bool isToday;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$day',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: isLocked ? colors.textMuted : colors.textPrimary,
          ),
        ),
        if (isToday) ...[
          SizedBox(width: spacing.xs),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.sm,
              vertical: spacing.xs / 2,
            ),
            decoration: BoxDecoration(
              color: colors.doorTodayHighlight,
              borderRadius: BorderRadius.circular(radii.badge),
            ),
            child: Text(
              'TODAY',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colors.textPrimary,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
