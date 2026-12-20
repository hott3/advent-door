// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';

/// Displays a Christmas ornament icon reflecting the 5 [AdventDoorStatus] states.
///
/// Stitch 対応: オーナメント状態アイコン（登録済み: ゴールド星 / 今日: クランベリーギフト / ロック: 鍵）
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
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;

    final (IconData icon, Color iconColor, Color? glowColor) = switch (status) {
      AdventDoorStatus.todayUnopened => (
          Icons.card_giftcard_rounded,
          cs.secondary,
          cs.secondaryContainer.withValues(alpha: 0.22),
        ),
      AdventDoorStatus.todayRegistered => (
          Icons.auto_awesome_rounded,
          colors.starlight,
          colors.ornamentGold.withValues(alpha: 0.28),
        ),
      AdventDoorStatus.pastRegistered => (
          Icons.star_rounded,
          colors.ornamentGold,
          colors.ornamentGold.withValues(alpha: 0.20),
        ),
      AdventDoorStatus.pastEmpty => (
          Icons.circle_outlined,
          cs.outline,
          null,
        ),
      AdventDoorStatus.futureLocked => (
          Icons.lock_outline_rounded,
          cs.outline,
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
