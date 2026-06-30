import 'dart:math';

import '../models/math_question.dart';

class QuestionGenerator {
  QuestionGenerator({Random? random}) : _random = random ?? Random();

  final Random _random;

  MathQuestion generate() {
    final operation = MathOperation.values[_random.nextInt(
      MathOperation.values.length,
    )];

    return switch (operation) {
      MathOperation.addition => _addition(),
      MathOperation.subtraction => _subtraction(),
      MathOperation.multiplication => _multiplication(),
      MathOperation.division => _division(),
    };
  }

  int _between(int min, int max) => min + _random.nextInt(max - min + 1);

  MathQuestion _addition() {
    final left = _between(1, 100);
    final right = _between(1, 100);
    return MathQuestion(
      leftOperand: left,
      rightOperand: right,
      operation: MathOperation.addition,
      answer: left + right,
    );
  }

  MathQuestion _subtraction() {
    final first = _between(1, 100);
    final second = _between(1, 100);
    final left = max(first, second);
    final right = min(first, second);
    return MathQuestion(
      leftOperand: left,
      rightOperand: right,
      operation: MathOperation.subtraction,
      answer: left - right,
    );
  }

  MathQuestion _multiplication() {
    final left = _between(1, 12);
    final right = _between(1, 12);
    return MathQuestion(
      leftOperand: left,
      rightOperand: right,
      operation: MathOperation.multiplication,
      answer: left * right,
    );
  }

  MathQuestion _division() {
    final right = _between(1, 12);
    final answer = _between(1, 12);
    final left = right * answer;
    return MathQuestion(
      leftOperand: left,
      rightOperand: right,
      operation: MathOperation.division,
      answer: answer,
    );
  }
}
