import 'waste_item.dart';

class Level {
  const Level({
    required this.levelNumber,
    required this.locationName,
    required this.spawnRate,
    required this.maxActiveItems,
    required this.targetItemsToSort,
    required this.maxContaminationPercent,
    required this.maxPileUps,
    required this.allowedWasteItems,
    this.starsEarned = 0,
  });

  final int levelNumber;
  final String locationName;
  final Duration spawnRate;
  final int maxActiveItems;
  final int targetItemsToSort;
  final double maxContaminationPercent;
  final int maxPileUps;
  final List<WasteItem> allowedWasteItems;
  final int? starsEarned;

  static int calculateStars(int score, double contamination) {
    if (contamination <= 0) {
      return 3;
    }

    if (contamination < 10 && score >= 60) {
      return 2;
    }

    return 1;
  }
}
