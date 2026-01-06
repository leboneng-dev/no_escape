import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputWidget extends StatefulWidget {
  final ValueChanged<String> onSubmit;

  const InputWidget({
    super.key,
    required this.onSubmit,
  });

  @override
  State<InputWidget> createState() => _InputWidgetState();
}

class _InputWidgetState extends State<InputWidget>
    with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  bool _submitted = false;

  late final AnimationController _pressCtrl;

  @override
  void initState() {
    super.initState();

    _pressCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      lowerBound: 0.0,
      upperBound: 0.04,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _pressCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_submitted) return;

    final text = _controller.text.trim();
    if (text.isEmpty) return;

    HapticFeedback.selectionClick();

    setState(() {
      _submitted = true;
    });

    widget.onSubmit(text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        const SizedBox(height: 12),

        // Answer "card" — visually similar to MCQ option
        AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceVariant,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: theme.dividerColor.withOpacity(0.15),
              width: 2,
            ),
          ),
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            enabled: !_submitted,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            style: theme.textTheme.titleMedium,
            decoration: const InputDecoration(
              hintText: 'Your answer',
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),

        const Spacer(),

        // Submit button — identical geometry to MCQ
        Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTapDown: _submitted ? null : (_) => _pressCtrl.forward(),
            onTapUp: _submitted
                ? null
                : (_) {
                    _pressCtrl.reverse();
                    _submit();
                  },
            onTapCancel: _submitted ? null : () => _pressCtrl.reverse(),
            child: AnimatedBuilder(
              animation: _pressCtrl,
              builder: (_, child) {
                return Transform.scale(
                  scale: 1 - _pressCtrl.value,
                  child: child,
                );
              },
              child: Container(
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _submitted
                      ? theme.colorScheme.surfaceVariant
                      : Colors.black,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  _submitted ? 'Checking…' : 'Submit',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: _submitted
                        ? theme.colorScheme.onSurfaceVariant
                        : Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
