import 'package:flutter/material.dart';

import '../features/game/game_screen.dart';
import '../models/level.dart';

class DemoGameScreen extends StatelessWidget {
  const DemoGameScreen({required this.level, super.key});

  final Level level;

  @override
  Widget build(BuildContext context) {
    return GameScreen(level: level);
  }
}
