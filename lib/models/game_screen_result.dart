import 'package:flutter/foundation.dart';

import 'level_result.dart';

enum GameResultAction {
  map,
  next,
}

@immutable
class GameScreenResult {
  const GameScreenResult({
    required this.result,
    required this.action,
  });

  final LevelResult result;
  final GameResultAction action;
}
