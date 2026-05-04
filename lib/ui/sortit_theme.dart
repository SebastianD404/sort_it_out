import 'package:flutter/material.dart';

/// Design tokens for the SortIt Out gameplay screen.
/// Keep this isolated so it does not conflict with existing app theme setup.
class SortItTheme {
  // Backgrounds
  static const background = Color(0xFFF5F4E8);
  static const card = Color(0xFFFCFBF4);
  static const spawn = Color(0xFFE8EBD0);

  // Text
  static const foreground = Color(0xFF2A4A35);
  static const muted = Color(0xFF6B7A5E);
  static const border = Color(0xFFD4DCC0);

  // Primary palette
  static const primary = Color(0xFF3E7A4E);
  static const primaryDark = Color(0xFF2A5A38);
  static const primaryLight = Color(0xFF5A9968);

  // Bin colors
  static const binBio = Color(0xFF4FA85F);
  static const binRecycle = Color(0xFF3B82F6);
  static const binResidual = Color(0xFF3D4452);
  static const binHazard = Color(0xFFE04848);

  // Gradients
  static const gradPrimary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[primaryLight, primaryDark],
  );

  static const gradBackground = RadialGradient(
    center: Alignment.topCenter,
    radius: 1.2,
    colors: <Color>[Color(0xFFF7F6E8), Color(0xFFE8EBD0)],
  );

  static const gradSpawn = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[Color(0xFFEEF1D6), Color(0xFFDDE3C0)],
  );

  static LinearGradient gradBin(Color base) => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: <Color>[
      base.withValues(alpha: 0.95),
      Color.lerp(base, Colors.black, 0.25)!,
    ],
  );

  // Shadows
  static const shadowSoft = <BoxShadow>[
    BoxShadow(
      color: Color(0x33304A35),
      blurRadius: 20,
      offset: Offset(0, 10),
      spreadRadius: -8,
    ),
  ];

  static const shadowCard = <BoxShadow>[
    BoxShadow(
      color: Color(0x22304A35),
      blurRadius: 14,
      offset: Offset(0, 6),
      spreadRadius: -6,
    ),
  ];

  static const shadowBin = <BoxShadow>[
    BoxShadow(
      color: Color(0x55202A22),
      blurRadius: 14,
      offset: Offset(0, 8),
      spreadRadius: -4,
    ),
  ];
}
