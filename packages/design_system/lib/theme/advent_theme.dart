import 'dart:ui' show lerpDouble;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Non-public primitive color palette for the advent-door design system.
abstract final class _PrimitiveColors {
  static const Color nightNavy = Color(0xFF0F172A);
  static const Color nightNavySurface = Color(0xFF1E293B);
  static const Color nightNavyLocked = Color(0xFF162032);
  static const Color christmasRed = Color(0xFFC62828);
  static const Color forestGreen = Color(0xFF1B5E20);
  static const Color gold = Color(0xFFFFD54F);
  static const Color snowWhite = Color(0xFFF8FAFC);
  static const Color slateMuted = Color(0xFF94A3B8);
  static const Color slateDim = Color(0xFF475569);
}

/// Non-public primitive spacing scale.
abstract final class _PrimitiveSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
}

/// Non-public primitive border radius scale.
abstract final class _PrimitiveRadii {
  static const double door = 16;
  static const double card = 20;
  static const double badge = 999;
}

/// Semantic color tokens for advent-door (1-tier ThemeExtension).
@immutable
class AdventColors extends ThemeExtension<AdventColors> {
  const AdventColors({
    required this.canvasBackground,
    required this.doorClosedSurface,
    required this.doorTodayHighlight,
    required this.doorOpenedSurface,
    required this.doorLockedSurface,
    required this.ornamentGlow,
    required this.ornamentMuted,
    required this.textPrimary,
    required this.textMuted,
  });

  factory AdventColors.standard() => const AdventColors(
        canvasBackground: _PrimitiveColors.nightNavy,
        doorClosedSurface: _PrimitiveColors.nightNavySurface,
        doorTodayHighlight: _PrimitiveColors.christmasRed,
        doorOpenedSurface: _PrimitiveColors.forestGreen,
        doorLockedSurface: _PrimitiveColors.nightNavyLocked,
        ornamentGlow: _PrimitiveColors.gold,
        ornamentMuted: _PrimitiveColors.slateDim,
        textPrimary: _PrimitiveColors.snowWhite,
        textMuted: _PrimitiveColors.slateMuted,
      );

  final Color canvasBackground;
  final Color doorClosedSurface;
  final Color doorTodayHighlight;
  final Color doorOpenedSurface;
  final Color doorLockedSurface;
  final Color ornamentGlow;
  final Color ornamentMuted;
  final Color textPrimary;
  final Color textMuted;

  @override
  AdventColors copyWith({
    Color? canvasBackground,
    Color? doorClosedSurface,
    Color? doorTodayHighlight,
    Color? doorOpenedSurface,
    Color? doorLockedSurface,
    Color? ornamentGlow,
    Color? ornamentMuted,
    Color? textPrimary,
    Color? textMuted,
  }) {
    return AdventColors(
      canvasBackground: canvasBackground ?? this.canvasBackground,
      doorClosedSurface: doorClosedSurface ?? this.doorClosedSurface,
      doorTodayHighlight: doorTodayHighlight ?? this.doorTodayHighlight,
      doorOpenedSurface: doorOpenedSurface ?? this.doorOpenedSurface,
      doorLockedSurface: doorLockedSurface ?? this.doorLockedSurface,
      ornamentGlow: ornamentGlow ?? this.ornamentGlow,
      ornamentMuted: ornamentMuted ?? this.ornamentMuted,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
    );
  }

  @override
  AdventColors lerp(ThemeExtension<AdventColors>? other, double t) {
    if (other is! AdventColors) {
      return this;
    }
    return AdventColors(
      canvasBackground:
          Color.lerp(canvasBackground, other.canvasBackground, t) ??
              canvasBackground,
      doorClosedSurface:
          Color.lerp(doorClosedSurface, other.doorClosedSurface, t) ??
              doorClosedSurface,
      doorTodayHighlight:
          Color.lerp(doorTodayHighlight, other.doorTodayHighlight, t) ??
              doorTodayHighlight,
      doorOpenedSurface:
          Color.lerp(doorOpenedSurface, other.doorOpenedSurface, t) ??
              doorOpenedSurface,
      doorLockedSurface:
          Color.lerp(doorLockedSurface, other.doorLockedSurface, t) ??
              doorLockedSurface,
      ornamentGlow:
          Color.lerp(ornamentGlow, other.ornamentGlow, t) ?? ornamentGlow,
      ornamentMuted:
          Color.lerp(ornamentMuted, other.ornamentMuted, t) ?? ornamentMuted,
      textPrimary:
          Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textMuted: Color.lerp(textMuted, other.textMuted, t) ?? textMuted,
    );
  }
}

/// Semantic spacing tokens for advent-door.
@immutable
class AdventSpacing extends ThemeExtension<AdventSpacing> {
  const AdventSpacing({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
  });

  factory AdventSpacing.standard() => const AdventSpacing(
        xs: _PrimitiveSpacing.xs,
        sm: _PrimitiveSpacing.sm,
        md: _PrimitiveSpacing.md,
        lg: _PrimitiveSpacing.lg,
      );

  final double xs;
  final double sm;
  final double md;
  final double lg;

  @override
  AdventSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
  }) {
    return AdventSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
    );
  }

  @override
  AdventSpacing lerp(ThemeExtension<AdventSpacing>? other, double t) {
    if (other is! AdventSpacing) {
      return this;
    }
    return AdventSpacing(
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
    );
  }
}

/// Semantic border radius tokens for advent-door.
@immutable
class AdventRadii extends ThemeExtension<AdventRadii> {
  const AdventRadii({
    required this.door,
    required this.card,
    required this.badge,
  });

  factory AdventRadii.standard() => const AdventRadii(
        door: _PrimitiveRadii.door,
        card: _PrimitiveRadii.card,
        badge: _PrimitiveRadii.badge,
      );

  final double door;
  final double card;
  final double badge;

  @override
  AdventRadii copyWith({
    double? door,
    double? card,
    double? badge,
  }) {
    return AdventRadii(
      door: door ?? this.door,
      card: card ?? this.card,
      badge: badge ?? this.badge,
    );
  }

  @override
  AdventRadii lerp(ThemeExtension<AdventRadii>? other, double t) {
    if (other is! AdventRadii) {
      return this;
    }
    return AdventRadii(
      door: lerpDouble(door, other.door, t) ?? door,
      card: lerpDouble(card, other.card, t) ?? card,
      badge: lerpDouble(badge, other.badge, t) ?? badge,
    );
  }
}

/// Type-safe accessors for advent-door semantic tokens on [ThemeData].
extension AdventThemeX on ThemeData {
  AdventColors get adventColors =>
      extension<AdventColors>() ?? AdventColors.standard();

  AdventSpacing get adventSpacing =>
      extension<AdventSpacing>() ?? AdventSpacing.standard();

  AdventRadii get adventRadii =>
      extension<AdventRadii>() ?? AdventRadii.standard();
}

/// Legacy-compatible [ThemeExtension] and MD3 [ThemeData] factory for advent-door.
@immutable
class AdventTheme extends ThemeExtension<AdventTheme> {
  const AdventTheme({
    required this.doorAccent,
    required this.canvasBackground,
  });

  /// Returns the Phase 1 compatible [AdventTheme] extension instance.
  factory AdventTheme.light() => const AdventTheme(
        doorAccent: _PrimitiveColors.christmasRed,
        canvasBackground: _PrimitiveColors.nightNavy,
      );

  /// Builds the full Material 3 [ThemeData] configured with advent-door tokens.
  static ThemeData themeData() {
    final colors = AdventColors.standard();
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _PrimitiveColors.christmasRed,
      brightness: Brightness.dark,
      surface: colors.doorClosedSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.canvasBackground,
      extensions: [
        colors,
        AdventSpacing.standard(),
        AdventRadii.standard(),
        AdventTheme.light(),
      ],
    );
  }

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
