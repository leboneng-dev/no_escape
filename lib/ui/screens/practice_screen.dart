import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:no_escape/ui/widgets/true_false_widget.dart';

import '../../core/models/math_question.dart';
import '../../core/models/misconception_stats.dart';
import '../../core/enums/misconception_tag.dart';
import '../../core/enums/question_type.dart';
import '../../core/services/question_repository.dart';
import '../../core/services/user_progress_service.dart';
import '../../core/logic/adaptive_engine.dart';
import '../../core/logic/answer_validator.dart';

import '../widgets/latex_view.dart';
import '../widgets/input_widget.dart';
import '../widgets/mcq_widget.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen>
    with SingleTickerProviderStateMixin {
  final Set<String> _asked = {};
  final Map<MisconceptionTag, MisconceptionStats> _stats = {};
  final UserProgressService _progress = UserProgressService();

  MathQuestion? _current;
  MathQuestion? _prefetched;

  bool _lastCorrect = false;

  late final AnimationController _feedbackCtrl;

  @override
  void initState() {
    super.initState();

    _feedbackCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );

    _loadInitial();
  }

  @override
  void dispose() {
    _feedbackCtrl.dispose();
    super.dispose();
  }

  // ------------------------------------------------
  // Question Flow
  // ------------------------------------------------

  void _loadInitial() {
  _current = _selectNext();
  _asked.add(_current!.id);
  _prefetchNext();
  setState(() {});
}

  MathQuestion _selectNext() {
  return AdaptiveEngine.selectNextQuestion(
    allQuestions: QuestionRepository.allQuestions,
    askedQuestionIds: _asked,
    stats: _stats,
  );
}


  void _prefetchNext() {
    _prefetched = _selectNext();
  }

  void _showUnrecognizedAnswer() {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Sorry...we don’t understand ur answer."),
      duration: Duration(seconds: 2),
    ),
  );
}


  void _handleAnswer(bool correct) {
    if (_current == null) return;

    AdaptiveEngine.recordAnswer(
      question: _current!,
      isCorrect: correct,
      stats: _stats,
    );

    _progress.recordAnswer(
      correct: correct,
      difficulty: _current!.difficulty,
    );

    _lastCorrect = correct;

    correct
        ? HapticFeedback.lightImpact()
        : HapticFeedback.mediumImpact();

    _feedbackCtrl.forward(from: 0);
    _showBottomFeedback();
  }

  void _showBottomFeedback() {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) {
        final color = _lastCorrect
            ? const Color(0xFF58CC02)
            : const Color(0xFFFF4B4B);

        return Container(
          height: 240,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(24),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _lastCorrect ? 'Correct!' : 'Incorrect',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                _current!.explanation,
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _advance();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _advance() {
  setState(() {
    _current = _prefetched;
    _asked.add(_current!.id);
    _prefetchNext();
  });
}

  // ------------------------------------------------
  // UI
  // ------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: theme.colorScheme.surface,
        centerTitle: true,
        title: _AnimatedStats(progress: _progress),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _current == null
                      ? const _SkeletonCard()
                      : AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: Card(
                            key: ValueKey(_current!.id),
                            elevation: 1.2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(22),
                              child: LatexView(
                                _current!.questionLatex,
                              ),
                            ),
                          ),
                        ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: _current == null
                        ? const _SkeletonInput()
                        : AnimatedSwitcher(
                            duration:
                                const Duration(milliseconds: 180),
                            child:
                                _buildAnswerWidget(_current!),
                          ),
                  ),
                ],
              ),
            ),

            // subtle correctness wash
            FadeTransition(
              opacity: _feedbackCtrl,
              child: Container(
                color: (_lastCorrect
                        ? Colors.green
                        : Colors.red)
                    .withOpacity(0.06),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnswerWidget(MathQuestion q) {
    switch (q.type) {
      case QuestionType.input:
  return InputWidget(
    key: ValueKey('input_${q.id}'),
    onSubmit: (input) {
      final verdict = AnswerValidator.validate(
        userAnswer: input,
        correctAnswer: q.answerLatex,
      );

      switch (verdict) {
        case AnswerVerdict.correct:
          _handleAnswer(true);
          break;

        case AnswerVerdict.incorrect:
          _handleAnswer(false);
          break;

        case AnswerVerdict.unrecognized:
          _showUnrecognizedAnswer();
          break;
      }
    },
  );


      case QuestionType.mcq:
        return McqWidget(
          key: ValueKey('mcq_${q.id}'),
          options: q.options!,
          correctIndex: q.correctAnswerIndex!,
          onSubmitted: _handleAnswer,
        );

      case QuestionType.trueFalse:
  return TrueFalseWidget(
    key: ValueKey('tf_${q.id}'),
    correctAnswer: q.answerLatex,
    onSubmitted: _handleAnswer,
  );

    }
  }
}


class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class _SkeletonInput extends StatelessWidget {
  const _SkeletonInput();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      height: 56,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}

class _AnimatedStats extends StatelessWidget {
  final UserProgressService progress;

  const _AnimatedStats({required this.progress});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _AnimatedValue(
          icon: Icons.star_rounded,
          color: Colors.amber,
          value: progress.xp,
        ),
        const SizedBox(width: 12),
        _AnimatedValue(
          icon: Icons.local_fire_department_rounded,
          color: Colors.orange,
          value: progress.streak,
        ),
      ],
    );
  }
}

class _AnimatedValue extends StatelessWidget {
  final IconData icon;
  final Color color;
  final int value;

  const _AnimatedValue({
    required this.icon,
    required this.color,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surfaceVariant
            .withOpacity(0.6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: value),
            duration: const Duration(milliseconds: 280),
            builder: (_, v, __) => Text('$v'),
          ),
        ],
      ),
    );
  }
}