// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'theme/advent_theme.dart';

export 'components/atoms/day_badge.dart';
export 'components/atoms/door_frame.dart';
export 'components/atoms/ornament_bauble.dart';
export 'components/atoms/ornament_icon.dart';
export 'components/atoms/ornament_svg_data.dart';
export 'components/molecules/advent_door_cell.dart';
export 'components/molecules/day_inspector_card.dart';
export 'components/molecules/entry_dialog.dart';
export 'components/molecules/pwa_install_dialog.dart';
export 'components/molecules/share_sheet.dart';
export 'models/advent_door_ui_state.dart';
export 'theme/advent_theme.dart';
export 'views/advent_calendar_view.dart';

/// Minimal placeholder widget to verify workspace wiring in Phase 1.
class AdventDoorPlaceholder extends StatelessWidget {
  const AdventDoorPlaceholder({
    super.key,
    this.label = 'Advent Door',
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    final adventTheme =
        Theme.of(context).extension<AdventTheme>() ?? AdventTheme.light();

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: adventTheme.canvasBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: adventTheme.doorAccent, width: 2),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: adventTheme.doorAccent,
            ),
      ),
    );
  }
}
