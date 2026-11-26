// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';

/// Displays a Christmas ornament icon reflecting the 5 [AdventDoorStatus] states.
class OrnamentIcon extends StatelessWidget {
  const OrnamentIcon({
    super.key,
    required this.status,
    this.size = 28,
  });

  final AdventDoorStatus status;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).adventColors;

    final (IconData icon, Color iconColor, Color? glowColor) = switch (status) {
      AdventDoorStatus.todayUnopened => (
          Icons.card_giftcard_rounded,
          colors.ornamentGlow,
          colors.doorTodayHighlight.withValues(alpha: 0.25),
        ),
      AdventDoorStatus.todayRegistered => (
          Icons.auto_awesome_rounded,
          colors.ornamentGlow,
          colors.ornamentGlow.withValues(alpha: 0.22),
        ),
      AdventDoorStatus.pastRegistered => (
          Icons.star_rounded,
          colors.ornamentGlow,
          colors.ornamentGlow.withValues(alpha: 0.16),
        ),
      AdventDoorStatus.pastEmpty => (
          Icons.circle_outlined,
          colors.ornamentMuted,
          null,
        ),
      AdventDoorStatus.futureLocked => (
          Icons.lock_outline_rounded,
          colors.ornamentMuted,
          null,
        ),
    };

    return Container(
      padding: EdgeInsets.all(size * 0.2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: glowColor ?? Colors.transparent,
      ),
      child: Icon(
        icon,
        size: size,
        color: iconColor,
      ),
    );
  }
}
