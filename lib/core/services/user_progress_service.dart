
import 'package:no_escape/core/enums/difficulty.dart';

class UserProgressService {
  int xp = 0;
  int streak = 0;

  void recordAnswer({
    required bool correct,
    required Difficulty difficulty,
  }) {
    if (correct) {
      streak++;
      xp += _xpForDifficulty(difficulty);
    } else {
      streak = 0;
    }
  }

  int _xpForDifficulty(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return 40;
      case Difficulty.medium:
        return 70;
      case Difficulty.hard:
        return 100;
    }
  }
}
