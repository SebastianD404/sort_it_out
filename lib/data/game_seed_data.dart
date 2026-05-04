import 'difficulty_curve.dart';
import 'item_pools.dart';
import '../models/level.dart';
import '../models/waste_item.dart';

class GameSeedData {
  static final levels = List<Level>.generate(15, (index) {
    final int levelNumber = index + 1;
    final difficulty = DifficultyCurve.byLevel[index];

    return Level(
      levelNumber: levelNumber,
      locationName: _locationNameFor(levelNumber),
      spawnRate: Duration(milliseconds: difficulty.spawnRateMs),
      maxActiveItems: difficulty.maxActiveItems,
      targetItemsToSort: difficulty.targetItemsToSort,
      maxContaminationPercent: difficulty.maxContaminationPercent,
      maxPileUps: difficulty.maxPileUps,
      allowedWasteItems: _itemPoolFor(levelNumber),
    );
  });

  static String _locationNameFor(int levelNumber) {
    if (levelNumber <= 5) {
      return 'House';
    }

    if (levelNumber <= 10) {
      return 'Street';
    }

    switch (levelNumber) {
      case 11:
        return 'School Library';
      case 12:
        return 'School Corridor';
      case 13:
        return 'School Canteen';
      case 14:
        return 'Classroom';
      case 15:
        return 'Science Lab';
      default:
        return 'School District';
    }
  }

  static List<WasteItem> _itemPoolFor(int levelNumber) {
    if (levelNumber <= 5) {
      return ItemPools.houseItemsForLevel(levelNumber);
    }

    if (levelNumber <= 10) {
      return ItemPools.streetItems;
    }

    switch (levelNumber) {
      case 11:
        return ItemPools.libraryItems;
      case 12:
        return ItemPools.corridorItems;
      case 13:
        return ItemPools.canteenItems;
      case 14:
        return ItemPools.classroomItems;
      case 15:
        return ItemPools.scienceLabItems;
      default:
        return ItemPools.corridorItems;
    }
  }
}
