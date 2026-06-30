enum MathOperation {
  addition('+'),
  subtraction('-'),
  multiplication('x'),
  division('÷');

  const MathOperation(this.symbol);

  final String symbol;
}

class MathQuestion {
  const MathQuestion({
    required this.leftOperand,
    required this.rightOperand,
    required this.operation,
    required this.answer,
  });

  final int leftOperand;
  final int rightOperand;
  final MathOperation operation;
  final int answer;

  String get displayText =>
      '$leftOperand ${operation.symbol} $rightOperand = ?';
}
