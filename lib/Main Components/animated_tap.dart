import 'package:flutter/material.dart';

class AnimatedTapButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  final Duration duration;
  final double scale;
  final double opacity;

  const AnimatedTapButton({
    super.key,
    required this.child,
    required this.onTap,
    this.duration = const Duration(milliseconds: 130),
    this.scale = 0.97,
    this.opacity = 0.92,
  });

  @override
  State<AnimatedTapButton> createState() => _AnimatedTapButtonState();
}

class _AnimatedTapButtonState extends State<AnimatedTapButton> {
  double _scale = 1;
  double _opacity = 1;

  void _pressDown() {
    setState(() {
      _scale = widget.scale;
      _opacity = widget.opacity;
    });
  }

  void _release() {
    setState(() {
      _scale = 1;
      _opacity = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _pressDown(),
      onPointerUp: (_) => _release(),
      child: AnimatedOpacity(
        duration: widget.duration,
        opacity: _opacity,
        child: AnimatedScale(
          duration: widget.duration,
          scale: _scale,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: widget.onTap,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
