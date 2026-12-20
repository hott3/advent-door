import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';
import 'ornament_svg_data.dart';

/// Christmas ornament Atom rendering all 32 Stitch-exact SVG designs
/// (`kStitchOrnamentPresets`) via `flutter_svg`.
///
/// Stitch 対応:
/// - `components_ornaments.html`: 32 パターン（使用中カラー / 未使用シルエット）
/// - `screen_light.html` / `screen_dark.html`: 1–25 日オーナメント＆Inspector ミニオーナメント
class OrnamentBauble extends StatelessWidget {
  const OrnamentBauble({
    super.key,
    required this.day,
    required this.status,
    this.size = 58,
    this.showStatusBadge = true,
  });

  /// 1-based ornament index (1..32). Days 1..25 map 1:1 to Stitch's 1..25,
  /// and 26..32 expose the remaining gallery designs.
  final int day;
  final AdventDoorStatus status;
  final double size;
  final bool showStatusBadge;

  /// Returns the Stitch [OrnamentPreset] corresponding to [day].
  static OrnamentPreset presetForDay(int day) {
    final normalized =
        ((day - 1) % kStitchOrnamentPresets.length + kStitchOrnamentPresets.length) %
            kStitchOrnamentPresets.length;
    return kStitchOrnamentPresets[normalized];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;
    final isDark = theme.brightness == Brightness.dark;
    final isVibrant =
        status.isOpened || status == AdventDoorStatus.todayUnopened;

    final preset = presetForDay(day);
    final svgMarkup = isVibrant ? preset.activeSvg : preset.unusedSvg;
    final tiltRadians = preset.tiltDegrees * math.pi / 180.0;
    final dayText = day.toString().padLeft(2, '0');

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: tiltRadians,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.string(
                  svgMarkup,
                  width: size,
                  height: size,
                  fit: BoxFit.contain,
                ),
                Align(
                  alignment: const Alignment(0, 0.22),
                  child: Stack(
                    children: [
                      // Dark outline stroke for legibility on any ornament color
                      Text(
                        dayText,
                        style: theme.adventTypography.monoLg.copyWith(
                          fontSize: size * 0.27,
                          fontWeight: FontWeight.w800,
                          foreground: Paint()
                            ..style = PaintingStyle.stroke
                            ..strokeWidth = math.max(2.0, size * 0.055)
                            ..color = isVibrant
                                ? const Color(0xFF09100C)
                                : (isDark
                                    ? const Color(0xFF080E0B)
                                    : const Color(0xAA09100C)),
                        ),
                      ),
                      Text(
                        dayText,
                        style: theme.adventTypography.monoLg.copyWith(
                          fontSize: size * 0.27,
                          fontWeight: FontWeight.w800,
                          color: isVibrant
                              ? Colors.white
                              : const Color(0xFFCBD5E1),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (showStatusBadge &&
              (status.isOpened || status == AdventDoorStatus.futureLocked))
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: size * 0.30,
                height: size * 0.30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark
                      ? cs.surfaceContainerHigh
                      : cs.surfaceContainerLowest,
                  border: Border.all(
                    color: cs.outlineVariant,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Icon(
                  status.isOpened
                      ? Icons.star_rounded
                      : Icons.lock_outline_rounded,
                  size: size * 0.19,
                  color: status.isOpened ? colors.accent : cs.outline,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
