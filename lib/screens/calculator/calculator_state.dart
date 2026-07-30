enum CalculatorOperation { add, subtract, multiply, divide }

class CalculatorState {
  const CalculatorState({
    this.display = '0',
    this.firstOperand,
    this.pendingOperation,
    this.shouldResetDisplay = false,
    this.error,
  });

  final String display;
  final double? firstOperand;
  final CalculatorOperation? pendingOperation;
  final bool shouldResetDisplay;
  final String? error;

  CalculatorState copyWith({
    String? display,
    double? firstOperand,
    CalculatorOperation? pendingOperation,
    bool? shouldResetDisplay,
    String? error,
    bool clearFirstOperand = false,
    bool clearPendingOperation = false,
    bool clearError = false,
  }) {
    return CalculatorState(
      display: display ?? this.display,
      firstOperand:
          clearFirstOperand ? null : (firstOperand ?? this.firstOperand),
      pendingOperation: clearPendingOperation
          ? null
          : (pendingOperation ?? this.pendingOperation),
      shouldResetDisplay: shouldResetDisplay ?? this.shouldResetDisplay,
      error: clearError ? null : (error ?? this.error),
    );
  }
}
