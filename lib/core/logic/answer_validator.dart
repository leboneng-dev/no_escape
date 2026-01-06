enum AnswerVerdict {
  correct,
  incorrect,
  unrecognized,
}

class AnswerValidator {
  static AnswerVerdict validate({
    required String userAnswer,
    required String correctAnswer,
  }) {
    final ua = _normalize(userAnswer);
    final ca = _normalize(correctAnswer);

    // Empty or meaningless input
    if (ua.isEmpty) {
      return AnswerVerdict.unrecognized;
    }

    // Exact normalized match
    if (ua == ca) {
      return AnswerVerdict.correct;
    }

    // Semantic equivalences
    if (_bothInfinity(ua, ca)) return AnswerVerdict.correct;
    if (_bothNegInfinity(ua, ca)) return AnswerVerdict.correct;
    if (_bothDNE(ua, ca)) return AnswerVerdict.correct;

    // Recognized math, but wrong
    if (_looksMathematical(ua)) {
      return AnswerVerdict.incorrect;
    }

    // We genuinely don't understand this
    return AnswerVerdict.unrecognized;
  }

  // --------------------------------------------------
  // Normalization
  // --------------------------------------------------

  static String _normalize(String input) {
    return input
        .trim()
        .toLowerCase()
        .replaceAll(' ', '')
        .replaceAll(r'\text{', '')
        .replaceAll('}', '')
        .replaceAll(r'\(', '')
        .replaceAll(r'\)', '')
        .replaceAll(r'\[', '')
        .replaceAll(r'\]', '');
  }

  // --------------------------------------------------
  // Semantic equivalence
  // --------------------------------------------------

  static bool _bothInfinity(String a, String b) =>
      _isInfinity(a) && _isInfinity(b);

  static bool _bothNegInfinity(String a, String b) =>
      _isNegInfinity(a) && _isNegInfinity(b);

  static bool _bothDNE(String a, String b) =>
      _isDNE(a) && _isDNE(b);

  static bool _isInfinity(String v) =>
      v == r'\infty' || v == 'infty' || v == 'infinity' || v == '∞';

  static bool _isNegInfinity(String v) =>
      v == r'-\infty' ||
      v == '-infty' ||
      v == '-infinity' ||
      v == '-∞';

  static bool _isDNE(String v) =>
      v == 'dne' ||
      v == 'doesnotexist' ||
      v == 'undefined';

  // --------------------------------------------------
  // Heuristics: does this look like math?
  // --------------------------------------------------

  static bool _looksMathematical(String v) {
    // numbers, signs, variables, fractions, powers
    final mathPattern = RegExp(r'^[0-9a-z+\-*/^().]+$');
    return mathPattern.hasMatch(v);
  }
}
