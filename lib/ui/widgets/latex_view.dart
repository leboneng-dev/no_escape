import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';

class LatexView extends StatelessWidget {
  final String latex;

  const LatexView(this.latex, {super.key});

  @override
  Widget build(BuildContext context) {
    return Math.tex(
      latex,
      textStyle: const TextStyle(fontSize: 20),
    );
  }
}
