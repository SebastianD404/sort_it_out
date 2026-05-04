import 'package:flutter/material.dart';

class AppColors {
  // Backgrounds
  static const background = Color(0xFFF5F4E8);
  static const card = Color(0xFFFCFBF4);
  static const spawn = Color(0xFFE8EBD0);

  // Text
  static const foreground = Color(0xFF2A4A35);
  static const muted = Color(0xFF6B7A5E);

  // Primary (forest green)
  static const primary = Color(0xFF3E7A4E);
  static const primaryDark = Color(0xFF2A5A38);
  static const primaryLight = Color(0xFF5A9968);

  // Bin colors
  static const binBio = Color(0xFF4FA85F);
  static const binRecycle = Color(0xFF3B82F6);
  static const binResidual = Color(0xFF3D4452);
  static const binHazard = Color(0xFFE04848);

  static const border = Color(0xFFD4DCC0);
}

class AppGradients {
  static const primary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.primaryLight, AppColors.primaryDark],
  );

  static const background = RadialGradient(
    center: Alignment.topCenter,
    radius: 1.2,
    colors: [Color(0xFFF7F6E8), Color(0xFFE8EBD0)],
  );

  static const spawn = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEEF1D6), Color(0xFFDDE3C0)],
  );

  static LinearGradient bin(Color base) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [base.withAlpha((0.95 * 255).round()), Color.lerp(base, Colors.black, 0.25)!],
      );
}

class AppShadows {
  static const soft = [
    BoxShadow(
      color: Color(0x33304A35),
      blurRadius: 20,
      offset: Offset(0, 10),
      spreadRadius: -8,
    ),
  ];

  static const card = [
    BoxShadow(
      color: Color(0x22304A35),
      blurRadius: 14,
      offset: Offset(0, 6),
      spreadRadius: -6,
    ),
  ];

  static const bin = [
    BoxShadow(
      color: Color(0x55202A22),
      blurRadius: 14,
      offset: Offset(0, 8),
      spreadRadius: -4,
    ),
  ];
}
