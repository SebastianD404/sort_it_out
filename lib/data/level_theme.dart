import 'package:flutter/material.dart';

class LevelTheme {
  const LevelTheme({
    required this.id,
    required this.backgroundImageAsset,
    required this.headerGradient,
    required this.spawnGradient,
    required this.accentColor,
  });

  final String id;
  final String backgroundImageAsset;
  final Gradient headerGradient;
  final Gradient spawnGradient;
  final Color accentColor;

  static const LevelTheme house = LevelTheme(
    id: 'house',
    backgroundImageAsset: 'assets/images/background/bg_house.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFFB66835), Color(0xFFD18E56)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFF4E6D8), Color(0xFFF1D8B8)],
    ),
    accentColor: Color(0xFFAD5A2A),
  );

  static const LevelTheme street = LevelTheme(
    id: 'street',
    backgroundImageAsset: 'assets/images/background/bg_street.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFF4F6E81), Color(0xFF7DA1C1)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFE8EDF2), Color(0xFFD3DCE5)],
    ),
    accentColor: Color(0xFF4A7AA4),
  );

  static const LevelTheme library = LevelTheme(
    id: 'library',
    backgroundImageAsset: 'assets/images/background/bg_library.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFF7B5938), Color(0xFFB78C59)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFF2E8DE), Color(0xFFDDD0B8)],
    ),
    accentColor: Color(0xFF8C613F),
  );

  static const LevelTheme corridor = LevelTheme(
    id: 'corridor',
    backgroundImageAsset: 'assets/images/background/bg_corridor.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFFD0749A), Color(0xFFE5A9CA)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFF7E8EE), Color(0xFFF2D7E2)],
    ),
    accentColor: Color(0xFFB35B85),
  );

  static const LevelTheme canteen = LevelTheme(
    id: 'canteen',
    backgroundImageAsset: 'assets/images/background/bg_canteen.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFFE5A33A), Color(0xFFF4C86E)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFFBF1DE), Color(0xFFF7E0B8)],
    ),
    accentColor: Color(0xFFD28B2F),
  );

  static const LevelTheme classroom = LevelTheme(
    id: 'classroom',
    backgroundImageAsset: 'assets/images/background/bg_classroom.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFF3D6D4D), Color(0xFF82AC80)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFEAF2E4), Color(0xFFD9E5CC)],
    ),
    accentColor: Color(0xFF4C7A56),
  );

  static const LevelTheme scienceLab = LevelTheme(
    id: 'scienceLab',
    backgroundImageAsset: 'assets/images/background/bg_sciencelab.png',
    headerGradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: <Color>[Color(0xFF297A8B), Color(0xFF74C2D1)],
    ),
    spawnGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: <Color>[Color(0xFFE7F4F7), Color(0xFFD4EBEF)],
    ),
    accentColor: Color(0xFF3E98A9),
  );

  static LevelTheme forLevel(int level) {
    if (level <= 5) return house;
    if (level <= 10) return street;
    if (level == 11) return library;
    if (level == 12) return corridor;
    if (level == 13) return canteen;
    if (level == 14) return classroom;
    return scienceLab;
  }
}
