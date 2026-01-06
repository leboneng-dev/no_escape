import 'package:no_escape/core/enums/difficulty.dart';

Difficulty nextDifficulty({
  required Difficulty current,
  required bool answeredCorrect,
}) {
  if (!answeredCorrect) {
    if (current == Difficulty.hard) return Difficulty.medium;
    if (current == Difficulty.medium) return Difficulty.easy;
    return Difficulty.easy;
  }

  if (current == Difficulty.easy) return Difficulty.medium;
  if (current == Difficulty.medium) return Difficulty.hard;
  return Difficulty.hard;
}
