class LevelDifficulty {
  const LevelDifficulty({
    required this.spawnRateMs,
    required this.maxActiveItems,
    required this.targetItemsToSort,
    required this.maxContaminationPercent,
    required this.maxPileUps,
  });

  final int spawnRateMs;
  final int maxActiveItems;
  final int targetItemsToSort;
  final double maxContaminationPercent;
  final int maxPileUps;
}

class DifficultyCurve {
  static const List<LevelDifficulty> byLevel = <LevelDifficulty>[
    LevelDifficulty(
      spawnRateMs: 2100,
      maxActiveItems: 10,
      targetItemsToSort: 12,
      maxContaminationPercent: 30,
      maxPileUps: 4,
    ),
    LevelDifficulty(
      spawnRateMs: 1900,
      maxActiveItems: 10,
      targetItemsToSort: 14,
      maxContaminationPercent: 29,
      maxPileUps: 4,
    ),
    LevelDifficulty(
      spawnRateMs: 1750,
      maxActiveItems: 11,
      targetItemsToSort: 15,
      maxContaminationPercent: 27,
      maxPileUps: 4,
    ),
    LevelDifficulty(
      spawnRateMs: 1600,
      maxActiveItems: 11,
      targetItemsToSort: 16,
      maxContaminationPercent: 25,
      maxPileUps: 3,
    ),
    LevelDifficulty(
      spawnRateMs: 1450,
      maxActiveItems: 12,
      targetItemsToSort: 18,
      maxContaminationPercent: 24,
      maxPileUps: 3,
    ),
    LevelDifficulty(
      spawnRateMs: 1350,
      maxActiveItems: 12,
      targetItemsToSort: 19,
      maxContaminationPercent: 22,
      maxPileUps: 3,
    ),
    LevelDifficulty(
      spawnRateMs: 1250,
      maxActiveItems: 12,
      targetItemsToSort: 20,
      maxContaminationPercent: 20,
      maxPileUps: 3,
    ),
    LevelDifficulty(
      spawnRateMs: 1150,
      maxActiveItems: 13,
      targetItemsToSort: 21,
      maxContaminationPercent: 19,
      maxPileUps: 2,
    ),
    LevelDifficulty(
      spawnRateMs: 1050,
      maxActiveItems: 13,
      targetItemsToSort: 23,
      maxContaminationPercent: 18,
      maxPileUps: 2,
    ),
    LevelDifficulty(
      spawnRateMs: 1100,
      maxActiveItems: 14,
      targetItemsToSort: 25,
      maxContaminationPercent: 16,
      maxPileUps: 2,
    ),
    LevelDifficulty(
      spawnRateMs: 1050,
      maxActiveItems: 14,
      targetItemsToSort: 22,
      maxContaminationPercent: 18,
      maxPileUps: 2,
    ),
    LevelDifficulty(
      spawnRateMs: 950,
      maxActiveItems: 15,
      targetItemsToSort: 24,
      maxContaminationPercent: 16,
      maxPileUps: 2,
    ),
    LevelDifficulty(
      spawnRateMs: 900,
      maxActiveItems: 15,
      targetItemsToSort: 26,
      maxContaminationPercent: 14,
      maxPileUps: 2,
    ),
    LevelDifficulty(
      spawnRateMs: 850,
      maxActiveItems: 16,
      targetItemsToSort: 28,
      maxContaminationPercent: 12,
      maxPileUps: 1,
    ),
    LevelDifficulty(
      spawnRateMs: 800, 
      maxActiveItems: 16,
      targetItemsToSort: 30,
      maxContaminationPercent: 10,
      maxPileUps: 2, 
    ),
  ];
}
