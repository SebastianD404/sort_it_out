import '../models/level_result.dart';

class StarRating {
  static int calculateFromResult(LevelResult result) {
    if (!result.didWin) {
      return 0;
    }

    // 3 stars: Perfect run (0 wrongs, no pile-ups, low contamination)
    if (result.wrongSorted == 0 &&
        result.pileUps == 0 &&
        result.contaminationPercent <= 15) {
      return 3;
    }

    // 2 stars: Good performance (1 wrong or 2-3 wrongs with acceptable pile-ups/contamination)
    if (result.wrongSorted == 1 ||
        (result.wrongSorted <= 3 &&
         result.pileUps <= 3 &&
         result.contaminationPercent <= 30)) {
      return 2;
    }

    return 1;
  }
}
