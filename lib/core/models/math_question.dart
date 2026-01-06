import '../enums/course.dart';
import '../enums/topic.dart';
import '../enums/difficulty.dart';
import '../enums/question_type.dart';
import '../enums/misconception_tag.dart';

class MathQuestion {
  final String id;
  final Course course;
  final Topic topic;
  final Difficulty difficulty;
  final QuestionType type;

  final String questionLatex;
  final String answerLatex;

  /// Explanation shown after answering
  final String? explanationLatex;

  /// Options for MCQ / True-False
  final List<String>? options;

  final List<MisconceptionTag> misconceptionTags;

  const MathQuestion({
    required this.id,
    required this.course,
    required this.topic,
    required this.difficulty,
    required this.type,
    required this.questionLatex,
    required this.answerLatex,
    this.explanationLatex,
    this.options,
    required this.misconceptionTags,
  });

  /// Index of the correct option (MCQ / TrueFalse)
  int? get correctAnswerIndex {
    if (options == null) return null;
    return options!.indexOf(answerLatex);
  }

  /// Safe explanation getter
  String get explanation =>
      explanationLatex ?? 'Let’s break this down step by step.';
}
