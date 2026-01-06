import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TrueFalseWidget extends StatefulWidget {
  final String correctAnswer;
  final ValueChanged<bool> onSubmitted;

  const TrueFalseWidget({
    super.key,
    required this.correctAnswer,
    required this.onSubmitted,
  });

  @override
  State<TrueFalseWidget> createState() => _TrueFalseWidgetState();
}


class _TrueFalseWidgetState extends State<TrueFalseWidget> {
  String? _selected;
  bool _locked = false;

  void _select(String value) {
  if (_locked) return;

  final correct = value == widget.correctAnswer;

  setState(() {
    _selected = value;
    _locked = true;
  });

  HapticFeedback.selectionClick();
  widget.onSubmitted(correct);
}


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        _TrueFalseButton(
          label: 'True',
          selected: _selected == 'True',
          enabled: !_locked,
          onTap: () => _select('True'),
          theme: theme,
        ),
        const SizedBox(height: 14),
        _TrueFalseButton(
          label: 'False',
          selected: _selected == 'False',
          enabled: !_locked,
          onTap: () => _select('False'),
          theme: theme,
        ),
      ],
    );
  }
}

// ------------------------------------------------------------
// Button
// ------------------------------------------------------------

class _TrueFalseButton extends StatefulWidget {
  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;
  final ThemeData theme;

  const _TrueFalseButton({
    required this.label,
    required this.selected,
    required this.enabled,
    required this.onTap,
    required this.theme,
  });

  @override
  State<_TrueFalseButton> createState() => _TrueFalseButtonState();
}

class _TrueFalseButtonState extends State<_TrueFalseButton>
    with SingleTickerProviderStateMixin {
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
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.selected
        ? widget.theme.colorScheme.surfaceVariant
        : widget.theme.colorScheme.surface;

    return GestureDetector(
      onTapDown: widget.enabled ? (_) => _pressCtrl.forward() : null,
      onTapUp: widget.enabled
          ? (_) {
              _pressCtrl.reverse();
              widget.onTap();
            }
          : null,
      onTapCancel: widget.enabled ? () => _pressCtrl.reverse() : null,
      child: AnimatedBuilder(
        animation: _pressCtrl,
        builder: (_, child) {
          return Transform.scale(
            scale: 1 - _pressCtrl.value,
            child: child,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          height: 56,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: widget.selected
                  ? widget.theme.colorScheme.primary.withOpacity(0.4)
                  : widget.theme.dividerColor.withOpacity(0.15),
            ),
          ),
          child: Text(
            widget.label,
            style: widget.theme.textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
