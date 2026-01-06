import 'dart:math';

import '../models/math_question.dart';
import '../models/misconception_stats.dart';
import '../enums/misconception_tag.dart';
import '../enums/difficulty.dart';
import 'mastery_logic.dart';

class AdaptiveEngine {
  static final _random = Random();

  /// Selects the next question using Duolingo-style adaptive logic
  static MathQuestion selectNextQuestion({
    required List<MathQuestion> allQuestions,
    required Set<String> askedQuestionIds,
    required Map<MisconceptionTag, MisconceptionStats> stats,
  }) {
    // 1. Compute need score for each misconception tag
    final Map<MisconceptionTag, double> needScores = {};

    for (final tag in MisconceptionTag.values) {
      final stat = stats[tag];

      if (stat == null || stat.attempted == 0) {
        // Untested concepts are high priority
        needScores[tag] = 1.0;
      } else {
        // Core Duolingo heuristic
        needScores[tag] = 1.0 - stat.accuracy;
      }
    }

    // 2. Choose a target misconception probabilistically by need
    final targetTag = _weightedChoice(needScores);

    final mastery = masteryFromAccuracy(
      stats[targetTag]?.accuracy ?? 0.0,
    );

    // 3. Determine allowed difficulties based on mastery
    final allowedDifficulties = _allowedDifficulties(mastery);

    // 4. Build candidate pool
    List<MathQuestion> pool = allQuestions.where((q) {
      return q.misconceptionTags.contains(targetTag) &&
          allowedDifficulties.contains(q.difficulty) &&
          !askedQuestionIds.contains(q.id);
    }).toList();

    // 5. Fallbacks (Duolingo always finds *something*)
    if (pool.isEmpty) {
      pool = allQuestions.where((q) {
        return q.misconceptionTags.contains(targetTag) &&
            !askedQuestionIds.contains(q.id);
      }).toList();
    }

    if (pool.isEmpty) {
      pool = allQuestions
          .where((q) => !askedQuestionIds.contains(q.id))
          .toList();
    }

    // Absolute fallback (very rare)
    if (pool.isEmpty) {
      pool = allQuestions;
    }

    pool.shuffle(_random);
    return pool.first;
  }

  /// Records the student’s answer and updates misconception stats
  static void recordAnswer({
    required MathQuestion question,
    required bool isCorrect,
    required Map<MisconceptionTag, MisconceptionStats> stats,
  }) {
    for (final tag in question.misconceptionTags) {
      stats.putIfAbsent(tag, () => MisconceptionStats());
      stats[tag]!.attempted++;
      if (isCorrect) {
        stats[tag]!.correct++;
      }
    }
  }

  /// Difficulty gating based on mastery
  static Set<Difficulty> _allowedDifficulties(MasteryLevel mastery) {
    switch (mastery) {
      case MasteryLevel.untested:
        return {Difficulty.easy};

      case MasteryLevel.weak:
        return {Difficulty.easy, Difficulty.medium};

      case MasteryLevel.learning:
        return {Difficulty.medium, Difficulty.easy};

      case MasteryLevel.mastered:
        // Mostly medium, rare hard
        return _random.nextDouble() < 0.3
            ? {Difficulty.hard}
            : {Difficulty.medium};
    }
  }

  /// Weighted random choice (Duolingo core mechanic)
  static MisconceptionTag _weightedChoice(
    Map<MisconceptionTag, double> weights,
  ) {
    final total = weights.values.reduce((a, b) => a + b);
    double r = _random.nextDouble() * total;

    for (final entry in weights.entries) {
      r -= entry.value;
      if (r <= 0) return entry.key;
    }

    return weights.keys.first;
  }
}
