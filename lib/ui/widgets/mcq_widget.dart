import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class McqWidget extends StatefulWidget {
  final List<String> options;
  final int correctIndex;
  final ValueChanged<bool> onSubmitted;

  const McqWidget({
    super.key,
    required this.options,
    required this.correctIndex,
    required this.onSubmitted,
  });

  @override
  State<McqWidget> createState() => _McqWidgetState();
}

class _McqWidgetState extends State<McqWidget> {
  int? _selectedIndex;
  bool _submitted = false;

  void _select(int index) {
    if (_submitted) return;

    HapticFeedback.selectionClick();

    setState(() {
      _selectedIndex = index;
    });
  }

  void _submit() {
    if (_selectedIndex == null) return;

    setState(() {
      _submitted = true;
    });

    final isCorrect = _selectedIndex == widget.correctIndex;
    widget.onSubmitted(isCorrect);
  }

  Color _optionColor(
    ThemeData theme,
    int index,
  ) {
    if (!_submitted) {
      return index == _selectedIndex
          ? theme.colorScheme.surfaceVariant
          : theme.colorScheme.surface;
    }

    if (index == widget.correctIndex) {
      return const Color(0xFF58CC02); // Duolingo green
    }

    if (index == _selectedIndex) {
      return const Color(0xFFFF4B4B); // Duolingo red
    }

    return theme.colorScheme.surface;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        const SizedBox(height: 12),

        // Options
        ...List.generate(widget.options.length, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _McqOptionTile(
              label: widget.options[index],
              enabled: !_submitted,
              color: _optionColor(theme, index),
              selected: index == _selectedIndex,
              onTap: () => _select(index),
              theme: theme,
            ),
          );
        }),

        const Spacer(),

        // Submit button (Duolingo-style)
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed:
                  _selectedIndex == null || _submitted ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Submit',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------
// Option Tile (reusable + animated)
// ------------------------------------------------------------

class _McqOptionTile extends StatefulWidget {
  final String label;
  final bool selected;
  final bool enabled;
  final Color color;
  final VoidCallback onTap;
  final ThemeData theme;

  const _McqOptionTile({
    required this.label,
    required this.selected,
    required this.enabled,
    required this.color,
    required this.onTap,
    required this.theme,
  });

  @override
  State<_McqOptionTile> createState() => _McqOptionTileState();
}

class _McqOptionTileState extends State<_McqOptionTile>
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
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.selected
                  ? widget.theme.colorScheme.primary.withOpacity(0.5)
                  : widget.theme.dividerColor.withOpacity(0.15),
              width: 2,
            ),
          ),
          child: Text(
            widget.label,
            style: widget.theme.textTheme.titleMedium?.copyWith(
              color: widget.color.computeLuminance() < 0.4
                  ? Colors.white
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
