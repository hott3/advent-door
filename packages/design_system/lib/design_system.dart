// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Placeholder [ThemeExtension] for the advent-door design system.
///
/// Full semantic tokens (colors, spacing, radii) will be added in Phase 2.
@immutable
class AdventTheme extends ThemeExtension<AdventTheme> {
  const AdventTheme({
    required this.doorAccent,
    required this.canvasBackground,
  });

  factory AdventTheme.light() => const AdventTheme(
        doorAccent: Color(0xFFB71C1C),
        canvasBackground: Color(0xFFFFFBF5),
      );

  final Color doorAccent;
  final Color canvasBackground;

  @override
  AdventTheme copyWith({
    Color? doorAccent,
    Color? canvasBackground,
  }) {
    return AdventTheme(
      doorAccent: doorAccent ?? this.doorAccent,
      canvasBackground: canvasBackground ?? this.canvasBackground,
    );
  }

  @override
  AdventTheme lerp(ThemeExtension<AdventTheme>? other, double t) {
    if (other is! AdventTheme) {
      return this;
    }
    return AdventTheme(
      doorAccent: Color.lerp(doorAccent, other.doorAccent, t) ?? doorAccent,
      canvasBackground:
          Color.lerp(canvasBackground, other.canvasBackground, t) ??
              canvasBackground,
    );
  }
}

/// Minimal placeholder widget to verify workspace wiring in Phase 1.
class AdventDoorPlaceholder extends StatelessWidget {
  const AdventDoorPlaceholder({
    super.key,
    this.label = 'Advent Door',
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    final adventTheme = Theme.of(context).extension<AdventTheme>() ??
        AdventTheme.light();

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
