// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../theme/advent_theme.dart';

/// Animated ornament door frame with Tonal Elevation (Light) / Liquid Glass
/// (Dark) styling and micro-interaction tokens.
///
/// Stitch 対応: オーナメント型セル容器（`rounded-lg` 16px + 2px ゴールド/クランベリーリング）
class DoorFrame extends StatelessWidget {
  const DoorFrame({
    super.key,
    required this.isOpen,
    required this.isToday,
    required this.isLocked,
    required this.child,
    this.isSelected = false,
    this.onTap,
    this.semanticLabel,
  });

  final bool isOpen;
  final bool isToday;
  final bool isLocked;
  final bool isSelected;
  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;
    final radii = theme.adventRadii;
    final spacing = theme.adventSpacing;
    final motion = theme.adventMotion;
    final isDark = theme.brightness == Brightness.dark;

    final Color backgroundColor;
    final Color borderColor;
    final double borderWidth;

    if (isOpen) {
      backgroundColor = isDark ? cs.primaryContainer : cs.primary;
      borderColor = (isToday || isSelected)
          ? colors.ornamentGold
          : colors.ornamentGold.withValues(alpha: 0.55);
      borderWidth = (isToday || isSelected) ? 2 : 1.5;
    } else if (isToday) {
      backgroundColor = isDark
          ? cs.surfaceContainerHigh.withValues(alpha: 0.85)
          : cs.surfaceContainerLowest;
      borderColor = isSelected ? colors.ornamentGold : cs.secondary;
      borderWidth = 2;
    } else if (isLocked) {
      backgroundColor =
          isDark ? cs.surfaceContainerLow : cs.surfaceContainerHigh;
      borderColor = cs.outlineVariant.withValues(alpha: 0.7);
      borderWidth = 1;
    } else {
      backgroundColor =
          isDark ? cs.surfaceContainer : cs.surfaceContainerLowest;
      borderColor = isSelected ? colors.ornamentGold : cs.outlineVariant;
      borderWidth = isSelected ? 2 : 1;
    }

    final borderRadius = BorderRadius.circular(radii.door);

    return Semantics(
      button: onTap != null,
      label: semanticLabel,
      child: AnimatedScale(
        scale: (isToday && !isOpen) || isSelected ? 1.02 : 1.0,
        duration: motion.stateChange,
        curve: motion.stateChangeCurve,
        child: AnimatedContainer(
          duration: motion.surfaceEnter,
          curve: motion.surfaceEnterCurve,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: borderRadius,
            border: Border.all(
              color: borderColor,
              width: borderWidth,
            ),
            boxShadow: (isToday || isSelected)
                ? [
                    BoxShadow(
                      color: (isOpen || isSelected
                              ? colors.ornamentGold
                              : cs.secondary)
                          .withValues(alpha: isDark ? 0.30 : 0.18),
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
              focusColor: colors.ornamentGold.withValues(alpha: 0.18),
              hoverColor: cs.onSurface.withValues(alpha: 0.05),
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
