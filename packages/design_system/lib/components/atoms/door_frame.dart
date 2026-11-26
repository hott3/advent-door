// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../theme/advent_theme.dart';

/// Animated door frame with micro-interaction and focus ring.
class DoorFrame extends StatelessWidget {
  const DoorFrame({
    super.key,
    required this.isOpen,
    required this.isToday,
    required this.isLocked,
    required this.child,
    this.onTap,
    this.semanticLabel,
  });

  final bool isOpen;
  final bool isToday;
  final bool isLocked;
  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final radii = theme.adventRadii;
    final spacing = theme.adventSpacing;

    final Color backgroundColor;
    final Color borderColor;
    final double borderWidth;

    if (isOpen) {
      backgroundColor = colors.doorOpenedSurface;
      borderColor = isToday
          ? colors.ornamentGlow
          : colors.ornamentGlow.withValues(alpha: 0.45);
      borderWidth = isToday ? 2 : 1.5;
    } else if (isToday) {
      backgroundColor = colors.doorClosedSurface;
      borderColor = colors.doorTodayHighlight;
      borderWidth = 2;
    } else if (isLocked) {
      backgroundColor = colors.doorLockedSurface;
      borderColor = colors.ornamentMuted.withValues(alpha: 0.4);
      borderWidth = 1;
    } else {
      backgroundColor = colors.doorClosedSurface;
      borderColor = colors.ornamentMuted.withValues(alpha: 0.5);
      borderWidth = 1;
    }

    final borderRadius = BorderRadius.circular(radii.door);

    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      child: AnimatedScale(
        scale: isToday && !isOpen ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: borderRadius,
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
            boxShadow: isToday
                ? [
                    BoxShadow(
                      color: (isOpen
                              ? colors.ornamentGlow
                              : colors.doorTodayHighlight)
                          .withValues(alpha: 0.28),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: borderRadius,
            child: InkWell(
              onTap: onTap,
              borderRadius: borderRadius,
              focusColor: colors.ornamentGlow.withValues(alpha: 0.18),
              hoverColor: colors.textPrimary.withValues(alpha: 0.06),
              child: Padding(
                padding: EdgeInsets.all(spacing.sm),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
