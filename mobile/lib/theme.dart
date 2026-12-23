import 'package:flutter/material.dart';

abstract final class Spacing {
  static const double small = 8;
  static const double medium = 16;
  static const double large = 24;
  static const double section = 32;
}

ThemeData aminoTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  const ink = Color(0xff211536);
  const violet = Color(0xff6237d8);
  const coral = Color(0xffff6b75);
  final scheme = ColorScheme.fromSeed(
    seedColor: violet,
    brightness: brightness,
    surface: dark ? const Color(0xff171321) : const Color(0xfffffbff),
    primary: dark ? const Color(0xffd0baff) : violet,
    onPrimary: dark ? const Color(0xff251449) : Colors.white,
    secondary: dark ? const Color(0xffffa4a8) : coral,
    onSurface: dark ? const Color(0xfff0eaf8) : ink,
  );
  final theme = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    scaffoldBackgroundColor: dark
        ? const Color(0xff171321)
        : const Color(0xfff8f5fc),
  );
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
      fillColor: dark ? scheme.surfaceContainerLow : Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    ),
    cardTheme: CardThemeData(
      color: dark ? const Color(0xff211b2c) : Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: dark ? const Color(0xff211b2c) : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      titleTextStyle: TextStyle(
        color: scheme.onSurface,
        fontSize: 22,
        fontWeight: FontWeight.w900,
        letterSpacing: -.4,
      ),
      contentTextStyle: TextStyle(
        color: scheme.onSurfaceVariant,
        fontSize: 15,
        height: 1.4,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: dark ? const Color(0xff211b2c) : Colors.white,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: dark ? const Color(0xff342a45) : const Color(0xff211536),
      contentTextStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: dark ? const Color(0xff211b2c) : Colors.white,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: dark ? const Color(0xff171321) : const Color(0xfff8f5fc),
      foregroundColor: scheme.onSurface,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: scheme.onSurface,
        fontSize: 21,
        fontWeight: FontWeight.w900,
        letterSpacing: -.5,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: dark ? const Color(0xff211b2c) : Colors.white,
      indicatorColor: dark ? const Color(0xff50378a) : const Color(0xffeee6ff),
      elevation: 8,
      height: 72,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontSize: 11,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w800
              : FontWeight.w600,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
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
