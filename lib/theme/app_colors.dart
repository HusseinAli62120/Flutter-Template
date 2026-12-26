// lib/core/theme/app_colors.dart
import 'package:material_ui/material_ui.dart';

class AppColors extends ThemeExtension<AppColors> {
  // Surfaces
  final Color background;
  final Color foreground;
  final Color border;
  final Color secondaryBackground;
  final Color secondaryForeground;
  final Color muted;
  final Color mutedForeground;
  final Color card;
  final Color cardForeground;
  final Color input;

  // Status
  final Color success;
  final Color warning;
  final Color error;
  final Color info;

  // Brand
  final Color primary;
  final Color secondary;

  // Extra background tokens
  final Color elevated;
  final Color accented;
  final Color invertedBackground;

  // Extra text tokens
  final Color dimmedForeground;
  final Color tonedForeground;
  final Color highlightedForeground;
  final Color invertedForeground;

  // Extra border tokens
  final Color borderMuted;
  final Color borderAccented;
  final Color borderInverted;

  // Custom
  final Color gold;

  const AppColors({
    required this.background,
    required this.foreground,
    required this.border,
    required this.secondaryBackground,
    required this.secondaryForeground,
    required this.muted,
    required this.mutedForeground,
    required this.card,
    required this.cardForeground,
    required this.input,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.primary,
    required this.secondary,
    required this.elevated,
    required this.accented,
    required this.invertedBackground,
    required this.dimmedForeground,
    required this.tonedForeground,
    required this.highlightedForeground,
    required this.invertedForeground,
    required this.borderMuted,
    required this.borderAccented,
    required this.borderInverted,
    required this.gold,
  });

  // Light mode — shadcn/ui default (Neutral)
  static const light = AppColors(
    // Surfaces
    background: Color(0xFFFFFFFF), // --background
    foreground: Color(0xFF0A0A0A), // --foreground
    card: Color(0xFFFFFFFF), // --card
    cardForeground: Color(0xFF0A0A0A), // --card-foreground
    secondaryBackground: Color(0xFFF5F5F5), // --secondary
    secondaryForeground: Color(0xFF171717), // --secondary-foreground
    muted: Color(0xFFF5F5F5), // --muted
    mutedForeground: Color(0xFF737373), // --muted-foreground
    border: Color(0xFFE5E5E5), // --border
    input: Color(0xFFE5E5E5), // --input
    // Brand
    primary: Color(0xFF171717), // --primary
    secondary: Color(0xFFF5F5F5), // --secondary
    // Status (shadcn ships --destructive; others use matching Tailwind tokens)
    error: Color(0xFFE7000B), // --destructive
    success: Color(0xFF16A34A),
    warning: Color(0xFFD97706),
    info: Color(0xFF2563EB),
    // Extra background tokens
    elevated: Color(0xFFFAFAFA), // neutral-50
    accented: Color(0xFFF5F5F5), // --accent
    invertedBackground: Color(0xFF0A0A0A), // neutral-950
    // Extra text tokens
    dimmedForeground: Color(0xFFA1A1A1), // neutral-400
    tonedForeground: Color(0xFF525252), // neutral-600
    highlightedForeground: Color(0xFF0A0A0A), // neutral-950
    invertedForeground: Color(0xFFFAFAFA), // --primary-foreground
    // Extra border tokens
    borderMuted: Color(0xFFF5F5F5), // neutral-100
    borderAccented: Color(0xFFD4D4D4), // neutral-300
    borderInverted: Color(0xFF171717), // neutral-900
    // Custom
    gold: Color(0xFFFFB300),
  );

  // Dark mode — shadcn/ui default (Neutral)
  static const dark = AppColors(
    // Surfaces
    background: Color(0xFF0A0A0A), // --background
    foreground: Color(0xFFFAFAFA), // --foreground
    card: Color(0xFF171717), // --card
    cardForeground: Color(0xFFFAFAFA), // --card-foreground
    secondaryBackground: Color(0xFF262626), // --secondary
    secondaryForeground: Color(0xFFFAFAFA), // --secondary-foreground
    muted: Color(0xFF262626), // --muted
    mutedForeground: Color(0xFFA1A1A1), // --muted-foreground
    border: Color(0x1AFFFFFF), // --border (white 10%)
    input: Color(0x26FFFFFF), // --input (white 15%)
    // Brand
    primary: Color(0xFFE5E5E5), // --primary
    secondary: Color(0xFF262626), // --secondary
    // Status
    error: Color(0xFFFF6467), // --destructive
    success: Color(0xFF22C55E),
    warning: Color(0xFFF59E0B),
    info: Color(0xFF3B82F6),
    // Extra background tokens
    elevated: Color(0xFF171717), // neutral-900
    accented: Color(0xFF262626), // --accent
    invertedBackground: Color(0xFFFAFAFA), // neutral-50
    // Extra text tokens
    dimmedForeground: Color(0xFF737373), // neutral-500
    tonedForeground: Color(0xFFD4D4D4), // neutral-300
    highlightedForeground: Color(0xFFFFFFFF), // white
    invertedForeground: Color(0xFF171717), // --primary-foreground
    // Extra border tokens
    borderMuted: Color(0xFF262626), // neutral-800
    borderAccented: Color(0xFF404040), // neutral-700
    borderInverted: Color(0xFFE5E5E5), // neutral-200
    // Custom
    gold: Color(0xFFFFB300),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? foreground,
    Color? border,
    Color? secondaryBackground,
    Color? secondaryForeground,
    Color? muted,
    Color? mutedForeground,
    Color? card,
    Color? cardForeground,
    Color? input,
    Color? success,
    Color? warning,
    Color? error,
    Color? info,
    Color? primary,
    Color? secondary,
    Color? elevated,
    Color? accented,
    Color? invertedBackground,
    Color? dimmedForeground,
    Color? tonedForeground,
    Color? highlightedForeground,
    Color? invertedForeground,
    Color? borderMuted,
    Color? borderAccented,
    Color? borderInverted,
    Color? gold,
    Color? chipBg,
    Color? chipText,
    Color? mainBtnBg,
  }) {
    return AppColors(
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      border: border ?? this.border,
      secondaryBackground: secondaryBackground ?? this.secondaryBackground,
      secondaryForeground: secondaryForeground ?? this.secondaryForeground,
      muted: muted ?? this.muted,
      mutedForeground: mutedForeground ?? this.mutedForeground,
      card: card ?? this.card,
      cardForeground: cardForeground ?? this.cardForeground,
      input: input ?? this.input,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      error: error ?? this.error,
      info: info ?? this.info,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      elevated: elevated ?? this.elevated,
      accented: accented ?? this.accented,
      invertedBackground: invertedBackground ?? this.invertedBackground,
      dimmedForeground: dimmedForeground ?? this.dimmedForeground,
      tonedForeground: tonedForeground ?? this.tonedForeground,
      highlightedForeground:
          highlightedForeground ?? this.highlightedForeground,
      invertedForeground: invertedForeground ?? this.invertedForeground,
      borderMuted: borderMuted ?? this.borderMuted,
      borderAccented: borderAccented ?? this.borderAccented,
      borderInverted: borderInverted ?? this.borderInverted,
      gold: gold ?? this.gold,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      border: Color.lerp(border, other.border, t)!,
      secondaryBackground: Color.lerp(
        secondaryBackground,
        other.secondaryBackground,
        t,
      )!,
      secondaryForeground: Color.lerp(
        secondaryForeground,
        other.secondaryForeground,
        t,
      )!,
      muted: Color.lerp(muted, other.muted, t)!,
      mutedForeground: Color.lerp(mutedForeground, other.mutedForeground, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardForeground: Color.lerp(cardForeground, other.cardForeground, t)!,
      input: Color.lerp(input, other.input, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      error: Color.lerp(error, other.error, t)!,
      info: Color.lerp(info, other.info, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      elevated: Color.lerp(elevated, other.elevated, t)!,
      accented: Color.lerp(accented, other.accented, t)!,
      invertedBackground: Color.lerp(
        invertedBackground,
        other.invertedBackground,
        t,
      )!,
      dimmedForeground: Color.lerp(
        dimmedForeground,
        other.dimmedForeground,
        t,
      )!,
      tonedForeground: Color.lerp(tonedForeground, other.tonedForeground, t)!,
      highlightedForeground: Color.lerp(
        highlightedForeground,
        other.highlightedForeground,
        t,
      )!,
      invertedForeground: Color.lerp(
        invertedForeground,
        other.invertedForeground,
        t,
      )!,
      borderMuted: Color.lerp(borderMuted, other.borderMuted, t)!,
      borderAccented: Color.lerp(borderAccented, other.borderAccented, t)!,
      borderInverted: Color.lerp(borderInverted, other.borderInverted, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
    );
  }

  // Convenient shorthand getter: AppColors.of(context)
  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>()!;
}
