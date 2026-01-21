// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';

class AppTheme {
  // Throw error for light theme
  static ThemeData get light => throw UnimplementedError();

  static ThemeData get dark {
    // Catppuccin Mocha Dark Theme
    const Color crust = Color(0xFF11111B);
    const Color mantle = Color(0xFF181825);
    const Color base = Color(0xFF1E1E2E);
    const Color surface0 = Color(0xFF313244);
    const Color surface1 = Color(0xFF45475A);
    const Color surface2 = Color(0xFF585B70);
    const Color overlay0 = Color(0xFF6C7086);
    const Color overlay1 = Color(0xFF7F849C);
    const Color overlay2 = Color(0xFF9399B2);

    const Color text = Color(0xFFCDD6F4);
    const Color textDark = Color(0xFF181825);
    const Color subtext1 = Color(0xFFBAC2DE);
    const Color subtext0 = Color(0xFFA6ADC8);

    const Color rosewater = Color(0xFFF5E0DC);
    const Color flamingo = Color(0xFFF2CDCD);
    const Color pink = Color(0xFFF5C2E7);
    const Color mauve = Color(0xFFCBA6F7);
    const Color red = Color(0xFFF38BA8);
    const Color maroon = Color(0xFFEBA0AC);
    const Color peach = Color(0xFFFAB387);
    const Color yellow = Color(0xFFF9E2AF);
    const Color green = Color(0xFFA6E3A1);
    const Color teal = Color(0xFF94E2D5);
    const Color blue = Color(0xFF89B4FA);
    const Color sapphire = Color(0xFF74C7EC);
    const Color lavender = Color(0xFFB4BEFE);

    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: mantle,
      cardColor: surface1,
      canvasColor: surface0,
      disabledColor: overlay2,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(fontFamily: "Satoshi"),
        headlineMedium: TextStyle(fontFamily: "Satoshi"),
        headlineSmall: TextStyle(fontFamily: "Satoshi"),

        displayLarge: TextStyle(fontFamily: "Satoshi"),
        displayMedium: TextStyle(fontFamily: "Satoshi"),
        displaySmall: TextStyle(fontFamily: "Satoshi"),

        bodyLarge: TextStyle(fontFamily: "Asap", color: text),
        bodyMedium: TextStyle(fontFamily: "Asap", color: subtext1),
        bodySmall: TextStyle(fontFamily: "Asap", color: subtext0),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: mantle,
        foregroundColor: text,
        elevation: 0,
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: mauve,
        foregroundColor: Colors.white,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: mauve,
          foregroundColor: textDark,
        ),
      ),

      colorScheme: const ColorScheme.dark(
        primary: mauve,
        secondary: blue,
        surface: base,
        surfaceDim: surface0,
        surfaceBright: surface1,
        onSurface: text,
        error: red,
        onPrimary: textDark,
        onSecondary: textDark,
        onError: textDark,
      ),

      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: subtext0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: surface0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: surface0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(50),
          borderSide: BorderSide(color: mauve),
        ),
      ),
    );
  }
}
