import 'package:flutter/material.dart';

/// Eco-themed colors shared by Login & Register screens.
class AuthTheme {
  static const Color background = Color(0xFFEAF7EE); // soft eco mint
  static const Color backgroundAlt = Color(0xFFD9F0E1);
  static const Color card = Colors.white;
  static const Color primary = Color(0xFF2E8B57); // sea green
  static const Color primaryDark = Color(0xFF1F6B43);
  static const Color textPrimary = Color(0xFF1B2B22);
  static const Color textMuted = Color(0xFF6B7C73);
  static const Color border = Color(0xFFD7E5DC);

  static const LinearGradient ecoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [background, backgroundAlt],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, Color(0xFF3CB371)],
  );

  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: const Color.fromRGBO(46, 139, 87, 0.08),
      blurRadius: 30,
      offset: const Offset(0, 12),
    ),
  ];
}
