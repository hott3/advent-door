import 'dart:ui' show lerpDouble;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Non-public primitive color palette aligned with Stitch
/// `Winter Craft Advent - Design System` (`Christmas Ornament Advent`).
abstract final class _PrimitiveColors {
  // Christmas Motif & Accent Tokens
  static const Color accent = Color(0xFFD97707);
  static const Color ornamentGold = Color(0xFFF59E0B);
  static const Color bellBrass = Color(0xFFEAB308);
  static const Color starlight = Color(0xFFFDE047);
  static const Color tinselSilver = Color(0xFFCBD5E1);
  static const Color appleCrimson = Color(0xFFDC2626);
  static const Color pineNeedle = Color(0xFF165B33);
  static const Color pineFrost = Color(0xFF6EE7B7);
  static const Color hearthBrick = Color(0xFF8C3B2B);
  static const Color flameAmber = Color(0xFFEA580C);

  // Safe Semantic Status Colors (WCAG AA Paired)
  static const Color success = Color(0xFF165B33);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFDCE5DA);
  static const Color onSuccessContainer = Color(0xFF004220);
  static const Color warning = Color(0xFF92400E);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFEF3C7);
  static const Color onWarningContainer = Color(0xFF451A03);
  static const Color info = Color(0xFF0369A1);
  static const Color onInfo = Color(0xFFFFFFFF);
  static const Color infoContainer = Color(0xFFE0F2FE);
  static const Color onInfoContainer = Color(0xFF0C4A6E);

  // Light Mode M3 Surface & Role Tokens (Ivory Snow)
  static const Color lightPrimary = Color(0xFF004220);
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightPrimaryContainer = Color(0xFF165B33);
  static const Color lightOnPrimaryContainer = Color(0xFF8DD19E);
  static const Color lightSecondary = Color(0xFFB6191A);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightSecondaryContainer = Color(0xFFD9352F);
  static const Color lightOnSecondaryContainer = Color(0xFFFFFBFF);
  static const Color lightTertiary = Color(0xFF7B4000);
  static const Color lightOnTertiary = Color(0xFFFFFFFF);
  static const Color lightTertiaryContainer = Color(0xFFFDE68A);
  static const Color lightOnTertiaryContainer = Color(0xFF451A03);
  static const Color lightError = Color(0xFFBA1A1A);
  static const Color lightOnError = Color(0xFFFFFFFF);
  static const Color lightErrorContainer = Color(0xFFFFDAD6);
  static const Color lightOnErrorContainer = Color(0xFF93000A);
  static const Color lightBackground = Color(0xFFFCF9F4);
  static const Color lightOnSurface = Color(0xFF1C1C19);
  static const Color lightSurfaceDim = Color(0xFFDCDAD5);
  static const Color lightSurfaceBright = Color(0xFFFCF9F4);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFF6F3EE);
  static const Color lightSurfaceContainer = Color(0xFFF0EDE9);
  static const Color lightSurfaceContainerHigh = Color(0xFFEBE8E3);
  static const Color lightSurfaceContainerHighest = Color(0xFFE5E2DD);
  static const Color lightSurfaceVariant = Color(0xFFDCE5DA);
  static const Color lightOnSurfaceVariant = Color(0xFF404941);
  static const Color lightOutline = Color(0xFF707970);
  static const Color lightOutlineVariant = Color(0xFFC0C9BE);
  static const Color lightInverseSurface = Color(0xFF31302D);
  static const Color lightInverseOnSurface = Color(0xFFF3F0EB);
  static const Color lightInversePrimary = Color(0xFF92D6A3);

  // Dark Mode M3 Surface & Role Tokens (Evergreen Night)
  static const Color darkPrimary = Color(0xFF6EE7B7);
  static const Color darkOnPrimary = Color(0xFF003820);
  static const Color darkPrimaryContainer = Color(0xFF165B33);
  static const Color darkOnPrimaryContainer = Color(0xFFD1FAE5);
  static const Color darkSecondary = Color(0xFFFCA5A5);
  static const Color darkOnSecondary = Color(0xFF5F0A0A);
  static const Color darkSecondaryContainer = Color(0xFFB91C1C);
  static const Color darkOnSecondaryContainer = Color(0xFFFEE2E2);
  static const Color darkTertiary = Color(0xFFFCD34D);
  static const Color darkOnTertiary = Color(0xFF451A03);
  static const Color darkTertiaryContainer = Color(0xFF92400E);
  static const Color darkOnTertiaryContainer = Color(0xFFFEF3C7);
  static const Color darkError = Color(0xFFFFB4AB);
  static const Color darkOnError = Color(0xFF690005);
  static const Color darkErrorContainer = Color(0xFF93000A);
  static const Color darkOnErrorContainer = Color(0xFFFFDAD6);
  static const Color darkBackground = Color(0xFF0D1611);
  static const Color darkOnSurface = Color(0xFFECF2EE);
  static const Color darkSurfaceDim = Color(0xFF09100C);
  static const Color darkSurfaceBright = Color(0xFF24382D);
  static const Color darkSurfaceContainerLowest = Color(0xFF080E0B);
  static const Color darkSurfaceContainerLow = Color(0xFF132019);
  static const Color darkSurfaceContainer = Color(0xFF182920);
  static const Color darkSurfaceContainerHigh = Color(0xFF203429);
  static const Color darkSurfaceContainerHighest = Color(0xFF294033);
  static const Color darkSurfaceVariant = Color(0xFF263B2F);
  static const Color darkOnSurfaceVariant = Color(0xFFB8C7BE);
  static const Color darkOutline = Color(0xFF829489);
  static const Color darkOutlineVariant = Color(0xFF2F473A);
  static const Color darkInverseSurface = Color(0xFFECF2EE);
  static const Color darkInverseOnSurface = Color(0xFF132019);
  static const Color darkInversePrimary = Color(0xFF165B33);
}

/// Non-public primitive spacing scale aligned with Stitch spacing tokens.
abstract final class _PrimitiveSpacing {
  static const double gutterXs = 4;
  static const double gutterSm = 8;
  static const double gutterMd = 12;
  static const double gutterLg = 16;
  static const double gutterXl = 24;
  static const double section = 24;
  static const double pageMargin = 16;
}

/// Non-public primitive border radius scale aligned with Stitch rounded tokens.
abstract final class _PrimitiveRadii {
  static const double sm = 4;
  static const double base = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double full = 9999;
}

/// Semantic color tokens for advent-door (1-tier ThemeExtension).
///
/// Material 3 standard roles live in [ThemeData.colorScheme], while
/// domain-specific advent door colors, Christmas motif accents, and WCAG AA
/// status pairs live here.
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
    this.surfaceVariant = _PrimitiveColors.darkSurfaceVariant,
    this.accent = _PrimitiveColors.accent,
    this.ornamentGold = _PrimitiveColors.ornamentGold,
    this.bellBrass = _PrimitiveColors.bellBrass,
    this.starlight = _PrimitiveColors.starlight,
    this.tinselSilver = _PrimitiveColors.tinselSilver,
    this.appleCrimson = _PrimitiveColors.appleCrimson,
    this.pineNeedle = _PrimitiveColors.pineNeedle,
    this.pineFrost = _PrimitiveColors.pineFrost,
    this.hearthBrick = _PrimitiveColors.hearthBrick,
    this.flameAmber = _PrimitiveColors.flameAmber,
    this.success = _PrimitiveColors.success,
    this.onSuccess = _PrimitiveColors.onSuccess,
    this.successContainer = _PrimitiveColors.successContainer,
    this.onSuccessContainer = _PrimitiveColors.onSuccessContainer,
    this.warning = _PrimitiveColors.warning,
    this.onWarning = _PrimitiveColors.onWarning,
    this.warningContainer = _PrimitiveColors.warningContainer,
    this.onWarningContainer = _PrimitiveColors.onWarningContainer,
    this.info = _PrimitiveColors.info,
    this.onInfo = _PrimitiveColors.onInfo,
    this.infoContainer = _PrimitiveColors.infoContainer,
    this.onInfoContainer = _PrimitiveColors.onInfoContainer,
  });

  /// Light mode (Ivory Snow + Tonal Elevation) semantic tokens.
  factory AdventColors.light() => const AdventColors(
        canvasBackground: _PrimitiveColors.lightBackground,
        doorClosedSurface: _PrimitiveColors.lightSurfaceContainerLowest,
        doorTodayHighlight: _PrimitiveColors.lightSecondary,
        doorOpenedSurface: _PrimitiveColors.lightPrimary,
        doorLockedSurface: _PrimitiveColors.lightSurfaceContainerHigh,
        ornamentGlow: _PrimitiveColors.ornamentGold,
        ornamentMuted: _PrimitiveColors.lightOutline,
        textPrimary: _PrimitiveColors.lightOnSurface,
        textMuted: _PrimitiveColors.lightOnSurfaceVariant,
        surfaceVariant: _PrimitiveColors.lightSurfaceVariant,
      );

  /// Dark mode (Evergreen Night + Liquid Glass) semantic tokens.
  factory AdventColors.dark() => const AdventColors(
        canvasBackground: _PrimitiveColors.darkBackground,
        doorClosedSurface: _PrimitiveColors.darkSurfaceContainer,
        doorTodayHighlight: _PrimitiveColors.darkSecondaryContainer,
        doorOpenedSurface: _PrimitiveColors.darkPrimaryContainer,
        doorLockedSurface: _PrimitiveColors.darkSurfaceContainerLow,
        ornamentGlow: _PrimitiveColors.darkTertiary,
        ornamentMuted: _PrimitiveColors.darkOutline,
        textPrimary: _PrimitiveColors.darkOnSurface,
        textMuted: _PrimitiveColors.darkOnSurfaceVariant,
        surfaceVariant: _PrimitiveColors.darkSurfaceVariant,
      );

  /// Default semantic tokens (maps to [AdventColors.dark] for backwards compatibility).
  factory AdventColors.standard() => AdventColors.dark();

  final Color canvasBackground;
  final Color doorClosedSurface;
  final Color doorTodayHighlight;
  final Color doorOpenedSurface;
  final Color doorLockedSurface;
  final Color ornamentGlow;
  final Color ornamentMuted;
  final Color textPrimary;
  final Color textMuted;
  final Color surfaceVariant;

  // Christmas Motif & Accent Tokens
  final Color accent;
  final Color ornamentGold;
  final Color bellBrass;
  final Color starlight;
  final Color tinselSilver;
  final Color appleCrimson;
  final Color pineNeedle;
  final Color pineFrost;
  final Color hearthBrick;
  final Color flameAmber;

  // Safe Semantic Status Colors (WCAG AA Paired)
  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color onInfo;
  final Color infoContainer;
  final Color onInfoContainer;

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
    Color? surfaceVariant,
    Color? accent,
    Color? ornamentGold,
    Color? bellBrass,
    Color? starlight,
    Color? tinselSilver,
    Color? appleCrimson,
    Color? pineNeedle,
    Color? pineFrost,
    Color? hearthBrick,
    Color? flameAmber,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? onInfoContainer,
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
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      accent: accent ?? this.accent,
      ornamentGold: ornamentGold ?? this.ornamentGold,
      bellBrass: bellBrass ?? this.bellBrass,
      starlight: starlight ?? this.starlight,
      tinselSilver: tinselSilver ?? this.tinselSilver,
      appleCrimson: appleCrimson ?? this.appleCrimson,
      pineNeedle: pineNeedle ?? this.pineNeedle,
      pineFrost: pineFrost ?? this.pineFrost,
      hearthBrick: hearthBrick ?? this.hearthBrick,
      flameAmber: flameAmber ?? this.flameAmber,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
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
      surfaceVariant:
          Color.lerp(surfaceVariant, other.surfaceVariant, t) ?? surfaceVariant,
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      ornamentGold:
          Color.lerp(ornamentGold, other.ornamentGold, t) ?? ornamentGold,
      bellBrass: Color.lerp(bellBrass, other.bellBrass, t) ?? bellBrass,
      starlight: Color.lerp(starlight, other.starlight, t) ?? starlight,
      tinselSilver:
          Color.lerp(tinselSilver, other.tinselSilver, t) ?? tinselSilver,
      appleCrimson:
          Color.lerp(appleCrimson, other.appleCrimson, t) ?? appleCrimson,
      pineNeedle: Color.lerp(pineNeedle, other.pineNeedle, t) ?? pineNeedle,
      pineFrost: Color.lerp(pineFrost, other.pineFrost, t) ?? pineFrost,
      hearthBrick: Color.lerp(hearthBrick, other.hearthBrick, t) ?? hearthBrick,
      flameAmber: Color.lerp(flameAmber, other.flameAmber, t) ?? flameAmber,
      success: Color.lerp(success, other.success, t) ?? success,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t) ?? onSuccess,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t) ??
              successContainer,
      onSuccessContainer:
          Color.lerp(onSuccessContainer, other.onSuccessContainer, t) ??
              onSuccessContainer,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      onWarning: Color.lerp(onWarning, other.onWarning, t) ?? onWarning,
      warningContainer:
          Color.lerp(warningContainer, other.warningContainer, t) ??
              warningContainer,
      onWarningContainer:
          Color.lerp(onWarningContainer, other.onWarningContainer, t) ??
              onWarningContainer,
      info: Color.lerp(info, other.info, t) ?? info,
      onInfo: Color.lerp(onInfo, other.onInfo, t) ?? onInfo,
      infoContainer:
          Color.lerp(infoContainer, other.infoContainer, t) ?? infoContainer,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t) ??
          onInfoContainer,
    );
  }
}

/// Semantic spacing tokens for advent-door aligned with Stitch `spacing` tokens.
@immutable
class AdventSpacing extends ThemeExtension<AdventSpacing> {
  const AdventSpacing({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    this.gutterMd = _PrimitiveSpacing.gutterMd,
    this.section = _PrimitiveSpacing.section,
    this.pageMargin = _PrimitiveSpacing.pageMargin,
  });

  factory AdventSpacing.standard() => const AdventSpacing(
        xs: _PrimitiveSpacing.gutterXs,
        sm: _PrimitiveSpacing.gutterSm,
        md: _PrimitiveSpacing.gutterLg,
        lg: _PrimitiveSpacing.gutterXl,
        gutterMd: _PrimitiveSpacing.gutterMd,
        section: _PrimitiveSpacing.section,
        pageMargin: _PrimitiveSpacing.pageMargin,
      );

  /// 4px (`gutter-xs`)
  final double xs;

  /// 8px (`gutter-sm`)
  final double sm;

  /// 12px (`gutter-md`)
  final double gutterMd;

  /// 16px (`gutter-lg`)
  final double md;

  /// 24px (`gutter-xl`)
  final double lg;

  /// 24px (`section`)
  final double section;

  /// 16px (`page-margin`)
  final double pageMargin;

  /// Stitch alias getters (1:1 correspondence with Stitch YAML token names).
  double get gutterXs => xs;
  double get gutterSm => sm;
  double get gutterLg => md;
  double get gutterXl => lg;

  @override
  AdventSpacing copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? gutterMd,
    double? section,
    double? pageMargin,
  }) {
    return AdventSpacing(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      gutterMd: gutterMd ?? this.gutterMd,
      section: section ?? this.section,
      pageMargin: pageMargin ?? this.pageMargin,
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
      gutterMd: lerpDouble(gutterMd, other.gutterMd, t) ?? gutterMd,
      section: lerpDouble(section, other.section, t) ?? section,
      pageMargin: lerpDouble(pageMargin, other.pageMargin, t) ?? pageMargin,
    );
  }
}

/// Semantic border radius tokens aligned with Stitch `rounded` tokens.
@immutable
class AdventRadii extends ThemeExtension<AdventRadii> {
  const AdventRadii({
    required this.door,
    required this.card,
    required this.badge,
    this.sm = _PrimitiveRadii.sm,
    this.base = _PrimitiveRadii.base,
    this.md = _PrimitiveRadii.md,
    this.lg = _PrimitiveRadii.lg,
    this.full = _PrimitiveRadii.full,
  });

  factory AdventRadii.standard() => const AdventRadii(
        door: _PrimitiveRadii.lg,
        card: _PrimitiveRadii.md,
        badge: _PrimitiveRadii.full,
        sm: _PrimitiveRadii.sm,
        base: _PrimitiveRadii.base,
        md: _PrimitiveRadii.md,
        lg: _PrimitiveRadii.lg,
        full: _PrimitiveRadii.full,
      );

  /// 16px — Ornament door / tile (`lg`)
  final double door;

  /// 12px — Card / dialog (`md`)
  final double card;

  /// 9999px — Full circle / pill badge (`full`)
  final double badge;

  /// 4px (`rounded-sm`)
  final double sm;

  /// 8px (`rounded` DEFAULT, input fields)
  final double base;

  /// 12px (`rounded-md`, cards & primary buttons)
  final double md;

  /// 16px (`rounded-lg`)
  final double lg;

  /// 9999px (`rounded-full`)
  final double full;

  @override
  AdventRadii copyWith({
    double? door,
    double? card,
    double? badge,
    double? sm,
    double? base,
    double? md,
    double? lg,
    double? full,
  }) {
    return AdventRadii(
      door: door ?? this.door,
      card: card ?? this.card,
      badge: badge ?? this.badge,
      sm: sm ?? this.sm,
      base: base ?? this.base,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      full: full ?? this.full,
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
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      base: lerpDouble(base, other.base, t) ?? base,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      full: lerpDouble(full, other.full, t) ?? full,
    );
  }
}

/// Style layer: custom typography tokens supplementing Material 3 [TextTheme].
///
/// Stitch `mono-lg`, `mono-sm` (Space Mono with tabular figures) and
/// `display-md-mobile` do not have direct 1:1 slots in MD3 [TextTheme].
@immutable
class AdventTypography extends ThemeExtension<AdventTypography> {
  const AdventTypography({
    required this.displayMdMobile,
    required this.monoLg,
    required this.monoSm,
  });

  factory AdventTypography.standard({required Color onSurface}) =>
      AdventTypography(
        displayMdMobile: TextStyle(
          fontFamily: 'Zen Maru Gothic',
          fontFamilyFallback: const ['Noto Sans JP', 'sans-serif'],
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 34 / 26,
          letterSpacing: -0.25,
          color: onSurface,
        ),
        monoLg: TextStyle(
          fontFamily: 'Space Mono',
          fontFamilyFallback: const ['monospace'],
          fontSize: 18,
          fontWeight: FontWeight.w700,
          height: 22 / 18,
          letterSpacing: 0,
          fontFeatures: const [FontFeature.tabularFigures()],
          color: onSurface,
        ),
        monoSm: TextStyle(
          fontFamily: 'Space Mono',
          fontFamilyFallback: const ['monospace'],
          fontSize: 12,
          fontWeight: FontWeight.w700,
          height: 16 / 12,
          letterSpacing: 0,
          fontFeatures: const [FontFeature.tabularFigures()],
          color: onSurface,
        ),
      );

  /// 26px / 34px Zen Maru Gothic Bold (`display-md-mobile`)
  final TextStyle displayMdMobile;

  /// 18px / 22px Space Mono Bold tabular (`mono-lg`)
  final TextStyle monoLg;

  /// 12px / 16px Space Mono Bold tabular (`mono-sm`)
  final TextStyle monoSm;

  @override
  AdventTypography copyWith({
    TextStyle? displayMdMobile,
    TextStyle? monoLg,
    TextStyle? monoSm,
  }) {
    return AdventTypography(
      displayMdMobile: displayMdMobile ?? this.displayMdMobile,
      monoLg: monoLg ?? this.monoLg,
      monoSm: monoSm ?? this.monoSm,
    );
  }

  @override
  AdventTypography lerp(ThemeExtension<AdventTypography>? other, double t) {
    if (other is! AdventTypography) {
      return this;
    }
    return AdventTypography(
      displayMdMobile:
          TextStyle.lerp(displayMdMobile, other.displayMdMobile, t) ??
              displayMdMobile,
      monoLg: TextStyle.lerp(monoLg, other.monoLg, t) ?? monoLg,
      monoSm: TextStyle.lerp(monoSm, other.monoSm, t) ?? monoSm,
    );
  }
}

/// Style layer: motion & micro-interaction tokens aligned with Stitch `motion`.
@immutable
class AdventMotion extends ThemeExtension<AdventMotion> {
  const AdventMotion({
    required this.stateChange,
    required this.surfaceEnter,
    required this.flameFlicker,
    required this.emberPulse,
    required this.ornamentShimmer,
    required this.snowDrift,
    this.stateChangeCurve = Curves.easeOut,
    this.surfaceEnterCurve = const Cubic(0.2, 0.0, 0.0, 1.0),
    this.ambientCurve = Curves.easeInOut,
  });

  factory AdventMotion.standard() => const AdventMotion(
        stateChange: Duration(milliseconds: 120),
        surfaceEnter: Duration(milliseconds: 200),
        flameFlicker: Duration(milliseconds: 1800),
        emberPulse: Duration(milliseconds: 2600),
        ornamentShimmer: Duration(milliseconds: 3200),
        snowDrift: Duration(milliseconds: 6000),
      );

  final Duration stateChange;
  final Duration surfaceEnter;
  final Duration flameFlicker;
  final Duration emberPulse;
  final Duration ornamentShimmer;
  final Duration snowDrift;
  final Curve stateChangeCurve;
  final Curve surfaceEnterCurve;
  final Curve ambientCurve;

  @override
  AdventMotion copyWith({
    Duration? stateChange,
    Duration? surfaceEnter,
    Duration? flameFlicker,
    Duration? emberPulse,
    Duration? ornamentShimmer,
    Duration? snowDrift,
    Curve? stateChangeCurve,
    Curve? surfaceEnterCurve,
    Curve? ambientCurve,
  }) {
    return AdventMotion(
      stateChange: stateChange ?? this.stateChange,
      surfaceEnter: surfaceEnter ?? this.surfaceEnter,
      flameFlicker: flameFlicker ?? this.flameFlicker,
      emberPulse: emberPulse ?? this.emberPulse,
      ornamentShimmer: ornamentShimmer ?? this.ornamentShimmer,
      snowDrift: snowDrift ?? this.snowDrift,
      stateChangeCurve: stateChangeCurve ?? this.stateChangeCurve,
      surfaceEnterCurve: surfaceEnterCurve ?? this.surfaceEnterCurve,
      ambientCurve: ambientCurve ?? this.ambientCurve,
    );
  }

  @override
  AdventMotion lerp(ThemeExtension<AdventMotion>? other, double t) {
    if (other is! AdventMotion) {
      return this;
    }
    return t < 0.5 ? this : other;
  }
}

/// Type-safe accessors for advent-door semantic tokens and styles on [ThemeData].
extension AdventThemeX on ThemeData {
  AdventColors get adventColors =>
      extension<AdventColors>() ??
      (brightness == Brightness.light
          ? AdventColors.light()
          : AdventColors.dark());

  AdventSpacing get adventSpacing =>
      extension<AdventSpacing>() ?? AdventSpacing.standard();

  AdventRadii get adventRadii =>
      extension<AdventRadii>() ?? AdventRadii.standard();

  AdventTypography get adventTypography =>
      extension<AdventTypography>() ??
      AdventTypography.standard(onSurface: colorScheme.onSurface);

  AdventMotion get adventMotion =>
      extension<AdventMotion>() ?? AdventMotion.standard();
}

/// Legacy-compatible [ThemeExtension] and Material 3 [ThemeData] factories for
/// `Winter Craft Advent - Design System`.
@immutable
class AdventTheme extends ThemeExtension<AdventTheme> {
  const AdventTheme({
    required this.doorAccent,
    required this.canvasBackground,
  });

  /// Returns the Phase 1 compatible [AdventTheme] extension instance.
  factory AdventTheme.light() => const AdventTheme(
        doorAccent: _PrimitiveColors.lightSecondary,
        canvasBackground: _PrimitiveColors.lightBackground,
      );

  factory AdventTheme.dark() => const AdventTheme(
        doorAccent: _PrimitiveColors.darkSecondaryContainer,
        canvasBackground: _PrimitiveColors.darkBackground,
      );

  /// Light mode Material 3 [ThemeData] (Ivory Snow + Tonal Elevation).
  static ThemeData lightThemeData() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: _PrimitiveColors.lightPrimary,
      onPrimary: _PrimitiveColors.lightOnPrimary,
      primaryContainer: _PrimitiveColors.lightPrimaryContainer,
      onPrimaryContainer: _PrimitiveColors.lightOnPrimaryContainer,
      secondary: _PrimitiveColors.lightSecondary,
      onSecondary: _PrimitiveColors.lightOnSecondary,
      secondaryContainer: _PrimitiveColors.lightSecondaryContainer,
      onSecondaryContainer: _PrimitiveColors.lightOnSecondaryContainer,
      tertiary: _PrimitiveColors.lightTertiary,
      onTertiary: _PrimitiveColors.lightOnTertiary,
      tertiaryContainer: _PrimitiveColors.lightTertiaryContainer,
      onTertiaryContainer: _PrimitiveColors.lightOnTertiaryContainer,
      error: _PrimitiveColors.lightError,
      onError: _PrimitiveColors.lightOnError,
      errorContainer: _PrimitiveColors.lightErrorContainer,
      onErrorContainer: _PrimitiveColors.lightOnErrorContainer,
      surface: _PrimitiveColors.lightBackground,
      onSurface: _PrimitiveColors.lightOnSurface,
      surfaceDim: _PrimitiveColors.lightSurfaceDim,
      surfaceBright: _PrimitiveColors.lightSurfaceBright,
      surfaceContainerLowest: _PrimitiveColors.lightSurfaceContainerLowest,
      surfaceContainerLow: _PrimitiveColors.lightSurfaceContainerLow,
      surfaceContainer: _PrimitiveColors.lightSurfaceContainer,
      surfaceContainerHigh: _PrimitiveColors.lightSurfaceContainerHigh,
      surfaceContainerHighest: _PrimitiveColors.lightSurfaceContainerHighest,
      onSurfaceVariant: _PrimitiveColors.lightOnSurfaceVariant,
      outline: _PrimitiveColors.lightOutline,
      outlineVariant: _PrimitiveColors.lightOutlineVariant,
      inverseSurface: _PrimitiveColors.lightInverseSurface,
      onInverseSurface: _PrimitiveColors.lightInverseOnSurface,
      inversePrimary: _PrimitiveColors.lightInversePrimary,
    );

    return _buildThemeData(
      colorScheme: colorScheme,
      adventColors: AdventColors.light(),
      legacyTheme: AdventTheme.light(),
    );
  }

  /// Dark mode Material 3 [ThemeData] (Evergreen Night + Liquid Glass).
  static ThemeData darkThemeData() {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: _PrimitiveColors.darkPrimary,
      onPrimary: _PrimitiveColors.darkOnPrimary,
      primaryContainer: _PrimitiveColors.darkPrimaryContainer,
      onPrimaryContainer: _PrimitiveColors.darkOnPrimaryContainer,
      secondary: _PrimitiveColors.darkSecondary,
      onSecondary: _PrimitiveColors.darkOnSecondary,
      secondaryContainer: _PrimitiveColors.darkSecondaryContainer,
      onSecondaryContainer: _PrimitiveColors.darkOnSecondaryContainer,
      tertiary: _PrimitiveColors.darkTertiary,
      onTertiary: _PrimitiveColors.darkOnTertiary,
      tertiaryContainer: _PrimitiveColors.darkTertiaryContainer,
      onTertiaryContainer: _PrimitiveColors.darkOnTertiaryContainer,
      error: _PrimitiveColors.darkError,
      onError: _PrimitiveColors.darkOnError,
      errorContainer: _PrimitiveColors.darkErrorContainer,
      onErrorContainer: _PrimitiveColors.darkOnErrorContainer,
      surface: _PrimitiveColors.darkBackground,
      onSurface: _PrimitiveColors.darkOnSurface,
      surfaceDim: _PrimitiveColors.darkSurfaceDim,
      surfaceBright: _PrimitiveColors.darkSurfaceBright,
      surfaceContainerLowest: _PrimitiveColors.darkSurfaceContainerLowest,
      surfaceContainerLow: _PrimitiveColors.darkSurfaceContainerLow,
      surfaceContainer: _PrimitiveColors.darkSurfaceContainer,
      surfaceContainerHigh: _PrimitiveColors.darkSurfaceContainerHigh,
      surfaceContainerHighest: _PrimitiveColors.darkSurfaceContainerHighest,
      onSurfaceVariant: _PrimitiveColors.darkOnSurfaceVariant,
      outline: _PrimitiveColors.darkOutline,
      outlineVariant: _PrimitiveColors.darkOutlineVariant,
      inverseSurface: _PrimitiveColors.darkInverseSurface,
      onInverseSurface: _PrimitiveColors.darkInverseOnSurface,
      inversePrimary: _PrimitiveColors.darkInversePrimary,
    );

    return _buildThemeData(
      colorScheme: colorScheme,
      adventColors: AdventColors.dark(),
      legacyTheme: AdventTheme.dark(),
    );
  }

  /// Default Material 3 [ThemeData] factory (backwards-compatible with Phase 1).
  static ThemeData themeData() => darkThemeData();

  static ThemeData _buildThemeData({
    required ColorScheme colorScheme,
    required AdventColors adventColors,
    required AdventTheme legacyTheme,
  }) {
    final textTheme = _buildTextTheme(colorScheme);
    final radii = AdventRadii.standard();
    final spacing = AdventSpacing.standard();

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      textTheme: textTheme,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radii.md),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.gutterLg,
            vertical: spacing.gutterMd,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.outlineVariant),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radii.md),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.gutterLg,
            vertical: spacing.gutterMd,
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.base),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.base),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radii.base),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: spacing.gutterMd,
          vertical: spacing.gutterSm + 2,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: colorScheme.outline),
      ),
      extensions: [
        adventColors,
        spacing,
        radii,
        AdventTypography.standard(onSurface: colorScheme.onSurface),
        AdventMotion.standard(),
        legacyTheme,
      ],
    );
  }

  static TextTheme _buildTextTheme(ColorScheme colorScheme) {
    const headingFallback = ['Noto Sans JP', 'sans-serif'];
    const bodyFallback = ['sans-serif'];

    return TextTheme(
      displayMedium: TextStyle(
        fontFamily: 'Zen Maru Gothic',
        fontFamilyFallback: headingFallback,
        fontSize: 36,
        fontWeight: FontWeight.w700,
        height: 44 / 36,
        letterSpacing: -0.5,
        color: colorScheme.onSurface,
      ),
      headlineLarge: TextStyle(
        fontFamily: 'Zen Maru Gothic',
        fontFamilyFallback: headingFallback,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 32 / 24,
        letterSpacing: -0.25,
        color: colorScheme.onSurface,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'Zen Maru Gothic',
        fontFamilyFallback: headingFallback,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 28 / 20,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'Zen Maru Gothic',
        fontFamilyFallback: headingFallback,
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 28 / 20,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      titleMedium: TextStyle(
        fontFamily: 'Zen Maru Gothic',
        fontFamilyFallback: headingFallback,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 24 / 16,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      titleSmall: TextStyle(
        fontFamily: 'Zen Maru Gothic',
        fontFamilyFallback: headingFallback,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 20 / 14,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      bodyLarge: TextStyle(
        fontFamily: 'Noto Sans JP',
        fontFamilyFallback: bodyFallback,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 24 / 15,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Noto Sans JP',
        fontFamilyFallback: bodyFallback,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 24 / 15,
        letterSpacing: 0,
        color: colorScheme.onSurface,
      ),
      bodySmall: TextStyle(
        fontFamily: 'Noto Sans JP',
        fontFamilyFallback: bodyFallback,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 20 / 13,
        letterSpacing: 0,
        color: colorScheme.onSurfaceVariant,
      ),
      labelLarge: TextStyle(
        fontFamily: 'Noto Sans JP',
        fontFamilyFallback: bodyFallback,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 20 / 14,
        letterSpacing: 0.1,
        color: colorScheme.onSurface,
      ),
      labelSmall: TextStyle(
        fontFamily: 'Noto Sans JP',
        fontFamilyFallback: bodyFallback,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        height: 16 / 12,
        letterSpacing: 0.2,
        color: colorScheme.onSurfaceVariant,
      ),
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
