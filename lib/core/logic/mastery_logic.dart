enum MasteryLevel {
  untested,
  weak,
  learning,
  mastered,
}

MasteryLevel masteryFromAccuracy(double accuracy) {
  if (accuracy == 0) return MasteryLevel.untested;
  if (accuracy < 0.5) return MasteryLevel.weak;
  if (accuracy < 0.8) return MasteryLevel.learning;
  return MasteryLevel.mastered;
}
