// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../theme/advent_theme.dart';

/// Displays the calendar day number (1-25) and an optional TODAY pill badge.
///
/// Stitch 対応: `Badge` (`badge-numeric` / `badge-warning`) + `mono-lg`
class DayBadge extends StatelessWidget {
  const DayBadge({
    super.key,
    required this.day,
    this.isToday = false,
    this.isLocked = false,
    this.onDarkSurface = false,
  });

  final int day;
  final bool isToday;
  final bool isLocked;
  final bool onDarkSurface;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final monoStyle = theme.adventTypography.monoLg;

    final Color dayColor;
    if (onDarkSurface) {
      dayColor = cs.onPrimary;
    } else if (isLocked) {
      dayColor = cs.outline;
    } else {
      dayColor = cs.onSurface;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$day',
          style: monoStyle.copyWith(color: dayColor),
        ),
        if (isToday) ...[
          SizedBox(width: spacing.xs),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.sm,
              vertical: spacing.xs / 2,
            ),
            decoration: BoxDecoration(
              color: cs.secondaryContainer,
              borderRadius: BorderRadius.circular(radii.full),
            ),
            child: Text(
              'TODAY',
              style: theme.textTheme.labelSmall?.copyWith(
                color: cs.onSecondaryContainer,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
