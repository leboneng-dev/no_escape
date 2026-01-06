import '../../core/models/math_question.dart';
import '../../core/enums/course.dart';
import '../../core/enums/topic.dart';
import '../../core/enums/difficulty.dart';
import '../../core/enums/question_type.dart';
import '../../core/enums/misconception_tag.dart';

const List<MathQuestion> limitsQuestions = [
  // EASY — limit vs value
  MathQuestion(
    id: 'lim_001',
    course: Course.calculus1,
    topic: Topic.limits,
    difficulty: Difficulty.easy,
    type: QuestionType.mcq,
    questionLatex: r'\lim_{x \to 2} (x^2 - 4)',
    options: const ['-4', '0', '2', '4'],
    answerLatex: r'0',
    explanationLatex:
        r'Substitute directly since the function is continuous.',
    misconceptionTags: [
      MisconceptionTag.limitVsValue,
    ],
  ),

  // EASY — one-sided limit (true / false)
  MathQuestion(
    id: 'lim_002',
    course: Course.calculus1,
    topic: Topic.limits,
    difficulty: Difficulty.easy,
    type: QuestionType.trueFalse,
    questionLatex:
        r'\lim_{x \to 0^-} \frac{1}{x} = -\infty',
    options: const ['True', 'False'],
    answerLatex: r'True',
    explanationLatex:
        r'Approaching from the left gives large negative values.',
    misconceptionTags: [
      MisconceptionTag.oneSidedLimit,
    ],
  ),

  // MEDIUM — infinite limit (input)
  MathQuestion(
    id: 'lim_003',
    course: Course.calculus1,
    topic: Topic.limits,
    difficulty: Difficulty.medium,
    type: QuestionType.input,
    questionLatex:
        r'\lim_{x \to 0^+} \frac{1}{x}',
    answerLatex: r'\infty',
    explanationLatex:
        r'The function grows without bound as x approaches 0 from the right.',
    misconceptionTags: [
      MisconceptionTag.infiniteLimit,
    ],
  ),

  // MEDIUM — limit ≠ value (piecewise)
  MathQuestion(
    id: 'lim_004',
    course: Course.calculus1,
    topic: Topic.limits,
    difficulty: Difficulty.medium,
    type: QuestionType.mcq,
    questionLatex: r'''
f(x) =
\begin{cases}
x^2 & x \neq 1 \\
5 & x = 1
\end{cases}

\text{Find } \lim_{x \to 1} f(x)
''',
    options: const ['1', '5', 'Does not exist', '0'],
    answerLatex: r'1',
    explanationLatex:
        r'The limit depends on nearby values, not the function value at 1.',
    misconceptionTags: [
      MisconceptionTag.limitVsValue,
      MisconceptionTag.piecewiseContinuity,
    ],
  ),

  // HARD — combined misconceptions (nonexistent limit)
  MathQuestion(
    id: 'lim_005',
    course: Course.calculus1,
    topic: Topic.limits,
    difficulty: Difficulty.hard,
    type: QuestionType.input,
    questionLatex:
        r'\lim_{x \to 0} \frac{|x|}{x}',
    answerLatex: r'\text{Does not exist}',
    explanationLatex:
        r'The left-hand limit is -1 and the right-hand limit is 1, so the limit does not exist.',
    misconceptionTags: [
      MisconceptionTag.oneSidedLimit,
      MisconceptionTag.limitVsValue,
    ],
  ),
];
