import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pmusic/shared/colors/light_mode_colors.dart';
import 'package:pmusic/shared/colors/primitive_colors.dart';

final class AppTheme {
  factory AppTheme() => _instance ??= const AppTheme._();

  const AppTheme._();

  PrimitiveColors get _colors => const LightModeColors();

  static AppTheme? _instance;

  ThemeData get lightTheme => ThemeData(
    fontFamily: 'Urbanist',
    useMaterial3: false,
    visualDensity: VisualDensity.standard,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    brightness: Brightness.light,
    scaffoldBackgroundColor: _colors.primary,
    appBarTheme: const AppBarTheme(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarDividerColor: Colors.transparent,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      hintFadeDuration: const Duration(milliseconds: 250),
      constraints: const BoxConstraints(maxHeight: 48),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: TextStyle(
        fontSize: 14,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: _colors.black300,
        overflow: TextOverflow.ellipsis,
      ),
      fillColor: _colors.inputColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        fontSize: 48,
        height: 1.22,
        fontWeight: FontWeight.w700,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      headlineMedium: TextStyle(
        fontSize: 38,
        height: 1.26,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      headlineSmall: TextStyle(
        fontSize: 32,
        height: 1.25,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      titleLarge: TextStyle(
        fontSize: 26,
        height: 1.38,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      titleMedium: TextStyle(
        fontSize: 22,
        height: 1.44,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      titleSmall: TextStyle(
        fontSize: 18,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.5,
        fontWeight: FontWeight.w500,
        color: _colors.black500,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  );
}
