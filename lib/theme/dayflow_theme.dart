import 'package:flutter/material.dart';

class DayflowColorsExtension extends ThemeExtension<DayflowColorsExtension> {
  final Color scaffoldBg;
  final Color surface;
  final Color card;
  final Color cardElevated;
  final Color secondarySurface;
  final Color border;
  final Color borderStrong;
  final Color borderSubtle;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color disabled;
  final Color highlight;
  final LinearGradient primaryGradient;
  final LinearGradient cardGradient;
  final LinearGradient heroGradient;
  final List<BoxShadow> cardShadow;
  final List<BoxShadow> glowShadow;
  final bool isDark;

  const DayflowColorsExtension({
    required this.scaffoldBg,
    required this.surface,
    required this.card,
    required this.cardElevated,
    required this.secondarySurface,
    required this.border,
    required this.borderStrong,
    required this.borderSubtle,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.disabled,
    required this.highlight,
    required this.primaryGradient,
    required this.cardGradient,
    required this.heroGradient,
    required this.cardShadow,
    required this.glowShadow,
    required this.isDark,
  });

  static const DayflowColorsExtension dark = DayflowColorsExtension(
    scaffoldBg: Color(0xFF050505),
    surface: Color(0xFF0A0A0A),
    card: Color(0xFF101010),
    cardElevated: Color(0xFF161616),
    secondarySurface: Color(0xFF1C1C1C),
    border: Color(0xFF292929),
    borderStrong: Color(0xFF383838),
    borderSubtle: Color(0xFF1E1E1E),
    primary: Color(0xFFFFFFFF),
    onPrimary: Color(0xFF000000),
    secondary: Color(0xFFB8B8B8),
    accent: Color(0xFFF5F5F5),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFB8B8B8),
    textMuted: Color(0xFF777777),
    disabled: Color(0xFF4A4A4A),
    highlight: Color(0xFFF5F5F5),
    primaryGradient: LinearGradient(
      colors: [Color(0xFFFFFFFF), Color(0xFFE0E0E0)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardGradient: LinearGradient(
      colors: [Color(0xFF161616), Color(0xFF101010)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    heroGradient: LinearGradient(
      colors: [Color(0xFF181818), Color(0xFF0D0D0D)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardShadow: [
      BoxShadow(color: Color(0x66000000), blurRadius: 16, offset: Offset(0, 6)),
    ],
    glowShadow: [
      BoxShadow(color: Color(0x1AFFFFFF), blurRadius: 20, offset: Offset(0, 8)),
    ],
    isDark: true,
  );

  static const DayflowColorsExtension light = DayflowColorsExtension(
    scaffoldBg: Color(0xFFF5F5F5),
    surface: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    cardElevated: Color(0xFFFAFAFA),
    secondarySurface: Color(0xFFEFEFEF),
    border: Color(0xFFE2E2E2),
    borderStrong: Color(0xFFD0D0D0),
    borderSubtle: Color(0xFFEDEDED),
    primary: Color(0xFF111111),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF666666),
    accent: Color(0xFF1A1A1A),
    textPrimary: Color(0xFF111111),
    textSecondary: Color(0xFF666666),
    textMuted: Color(0xFF999999),
    disabled: Color(0xFFCCCCCC),
    highlight: Color(0xFF1A1A1A),
    primaryGradient: LinearGradient(
      colors: [Color(0xFF111111), Color(0xFF222222)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardGradient: LinearGradient(
      colors: [Color(0xFFFFFFFF), Color(0xFFFAFAFA)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    heroGradient: LinearGradient(
      colors: [Color(0xFFFFFFFF), Color(0xFFF0F0F0)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    cardShadow: [
      BoxShadow(color: Color(0x0A000000), blurRadius: 14, offset: Offset(0, 4)),
      BoxShadow(color: Color(0x05000000), blurRadius: 4, offset: Offset(0, 1)),
    ],
    glowShadow: [
      BoxShadow(color: Color(0x14000000), blurRadius: 20, offset: Offset(0, 8)),
    ],
    isDark: false,
  );

  @override
  ThemeExtension<DayflowColorsExtension> copyWith({
    Color? scaffoldBg,
    Color? surface,
    Color? card,
    Color? cardElevated,
    Color? secondarySurface,
    Color? border,
    Color? borderStrong,
    Color? borderSubtle,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? accent,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? disabled,
    Color? highlight,
    LinearGradient? primaryGradient,
    LinearGradient? cardGradient,
    LinearGradient? heroGradient,
    List<BoxShadow>? cardShadow,
    List<BoxShadow>? glowShadow,
    bool? isDark,
  }) {
    return DayflowColorsExtension(
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      cardElevated: cardElevated ?? this.cardElevated,
      secondarySurface: secondarySurface ?? this.secondarySurface,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      disabled: disabled ?? this.disabled,
      highlight: highlight ?? this.highlight,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      cardGradient: cardGradient ?? this.cardGradient,
      heroGradient: heroGradient ?? this.heroGradient,
      cardShadow: cardShadow ?? this.cardShadow,
      glowShadow: glowShadow ?? this.glowShadow,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  ThemeExtension<DayflowColorsExtension> lerp(
    covariant ThemeExtension<DayflowColorsExtension>? other,
    double t,
  ) {
    if (other is! DayflowColorsExtension) {
      return this;
    }
    return DayflowColorsExtension(
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardElevated: Color.lerp(cardElevated, other.cardElevated, t)!,
      secondarySurface: Color.lerp(
        secondarySurface,
        other.secondarySurface,
        t,
      )!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      primaryGradient: LinearGradient.lerp(
        primaryGradient,
        other.primaryGradient,
        t,
      )!,
      cardGradient: LinearGradient.lerp(cardGradient, other.cardGradient, t)!,
      heroGradient: LinearGradient.lerp(heroGradient, other.heroGradient, t)!,
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
      glowShadow: t < 0.5 ? glowShadow : other.glowShadow,
      isDark: t < 0.5 ? isDark : other.isDark,
    );
  }
}

extension DayflowThemeContext on BuildContext {
  DayflowColorsExtension get colors {
    return Theme.of(this).extension<DayflowColorsExtension>() ??
        (Theme.of(this).brightness == Brightness.dark
            ? DayflowColorsExtension.dark
            : DayflowColorsExtension.light);
  }
}

class DayflowTheme {
  static ThemeData get darkTheme {
    const ext = DayflowColorsExtension.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ext.scaffoldBg,
      colorScheme: ColorScheme.dark(
        primary: ext.primary,
        onPrimary: ext.onPrimary,
        secondary: ext.secondary,
        surface: ext.surface,
        surfaceContainerLow: ext.card,
        surfaceContainer: ext.cardElevated,
        error: const Color(0xFFFFFFFF),
        onSurface: ext.textPrimary,
      ),
      fontFamily: 'Segoe UI',
      extensions: const [ext],
      cardTheme: CardThemeData(
        color: ext.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: ext.border, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ext.cardElevated,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        hintStyle: TextStyle(color: ext.textMuted, fontSize: 14),
        labelStyle: TextStyle(color: ext.textSecondary, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ext.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ext.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ext.borderStrong, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ext.primary,
          foregroundColor: ext.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: ext.surface,
        modalBackgroundColor: ext.surface,
        elevation: 10,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }

  static ThemeData get lightTheme {
    const ext = DayflowColorsExtension.light;

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: ext.scaffoldBg,
      colorScheme: ColorScheme.light(
        primary: ext.primary,
        onPrimary: ext.onPrimary,
        secondary: ext.secondary,
        surface: ext.surface,
        surfaceContainerLow: ext.card,
        surfaceContainer: ext.secondarySurface,
        error: const Color(0xFF111111),
        onSurface: ext.textPrimary,
      ),
      fontFamily: 'Segoe UI',
      extensions: const [ext],
      cardTheme: CardThemeData(
        color: ext.card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: ext.border, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ext.secondarySurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        hintStyle: TextStyle(color: ext.textMuted, fontSize: 14),
        labelStyle: TextStyle(color: ext.textSecondary, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ext.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ext.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: ext.borderStrong, width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ext.primary,
          foregroundColor: ext.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: ext.surface,
        modalBackgroundColor: ext.surface,
        elevation: 10,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
    );
  }
}
