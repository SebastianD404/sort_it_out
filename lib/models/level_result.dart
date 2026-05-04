class LevelResult {
  const LevelResult({
    required this.levelNumber,
    required this.didWin,
    required this.correctSorted,
    required this.wrongSorted,
    required this.pileUps,
    required this.contaminationPercent,
    required this.score,
  });

  final int levelNumber;
  final bool didWin;
  final int correctSorted;
  final int wrongSorted;
  final int pileUps;
  final double contaminationPercent;
  final int score;
}
