import 'package:no_escape/core/models/math_question.dart';
import 'package:no_escape/data/calculus1/limits_questions.dart';


class QuestionRepository {
  static List<MathQuestion> get allQuestions => [
        ...limitsQuestions,
      ];
}
