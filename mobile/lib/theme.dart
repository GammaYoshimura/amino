import 'package:flutter/material.dart';

abstract final class Spacing {
  static const double small = 8;
  static const double medium = 16;
  static const double large = 24;
  static const double section = 32;
}

ThemeData aminoTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xff5d3adb),
    brightness: brightness,
    surface: dark ? const Color(0xff171524) : const Color(0xfffaf9ff),
    primary: dark ? const Color(0xffc7b9ff) : const Color(0xff5430c7),
    onPrimary: dark ? const Color(0xff21134a) : Colors.white,
  );
  final theme = ThemeData(colorScheme: scheme, useMaterial3: true);
  return theme.copyWith(
    textTheme: theme.textTheme.copyWith(
      headlineLarge: theme.textTheme.headlineLarge!.copyWith(
        fontWeight: FontWeight.w900,
        letterSpacing: -1.5,
      ),
      headlineMedium: theme.textTheme.headlineMedium!.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -.8,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLow,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(54),
        textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
    ),
  );
}

@immutable
class CommunityStyle extends ThemeExtension<CommunityStyle> {
  const CommunityStyle({required this.accent});
  final Color accent;

  @override
  CommunityStyle copyWith({Color? accent}) =>
      CommunityStyle(accent: accent ?? this.accent);

  @override
  CommunityStyle lerp(covariant CommunityStyle? other, double t) =>
      other == null
      ? this
      : CommunityStyle(accent: Color.lerp(accent, other.accent, t)!);
}

ThemeData communityTheme(ThemeData base, Color accent) => base.copyWith(
  extensions: <ThemeExtension<dynamic>>[CommunityStyle(accent: accent)],
);
