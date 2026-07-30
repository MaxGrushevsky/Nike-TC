import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'calculator_state.dart';

class CalculatorNotifier extends Notifier<CalculatorState> {
  @override
  CalculatorState build() => const CalculatorState();

  void inputDigit(String digit) {
    final current = state.error != null ? '0' : state.display;
    final nextDisplay = state.shouldResetDisplay || current == '0'
        ? digit
        : '$current$digit';

    state = state.copyWith(
      display: nextDisplay,
      shouldResetDisplay: false,
      clearError: true,
    );
  }

  void inputDecimal() {
    final current = state.error != null ? '0' : state.display;
    if (state.shouldResetDisplay) {
      state = state.copyWith(
        display: '0.',
        shouldResetDisplay: false,
        clearError: true,
      );
      return;
    }
    if (current.contains('.')) return;
    state = state.copyWith(display: '$current.', clearError: true);
  }

  void setOperation(CalculatorOperation operation) {
    final value = _parseDisplay();
    if (value == null) return;

    if (state.firstOperand != null &&
        state.pendingOperation != null &&
        !state.shouldResetDisplay) {
      final result = _compute(
        state.firstOperand!,
        value,
        state.pendingOperation!,
      );
      if (result == null) {
        state = const CalculatorState(error: 'Error', display: 'Error');
        return;
      }
      state = CalculatorState(
        display: _format(result),
        firstOperand: result,
        pendingOperation: operation,
        shouldResetDisplay: true,
      );
      return;
    }

    state = state.copyWith(
      firstOperand: value,
      pendingOperation: operation,
      shouldResetDisplay: true,
      clearError: true,
    );
  }

  void calculate() {
    final second = _parseDisplay();
    final first = state.firstOperand;
    final operation = state.pendingOperation;
    if (second == null || first == null || operation == null) return;

    final result = _compute(first, second, operation);
    if (result == null) {
      state = const CalculatorState(error: 'Error', display: 'Error');
      return;
    }

    state = CalculatorState(
      display: _format(result),
      shouldResetDisplay: true,
    );
  }

  void clear() {
    state = const CalculatorState();
  }

  void toggleSign() {
    final value = _parseDisplay();
    if (value == null || value == 0) return;
    state = state.copyWith(
      display: _format(-value),
      shouldResetDisplay: false,
      clearError: true,
    );
  }

  void percent() {
    final value = _parseDisplay();
    if (value == null) return;
    state = state.copyWith(
      display: _format(value / 100),
      shouldResetDisplay: true,
      clearError: true,
    );
  }

  double? _parseDisplay() {
    if (state.error != null) return null;
    return double.tryParse(state.display);
  }

  double? _compute(
    double left,
    double right,
    CalculatorOperation operation,
  ) {
    switch (operation) {
      case CalculatorOperation.add:
        return left + right;
      case CalculatorOperation.subtract:
        return left - right;
      case CalculatorOperation.multiply:
        return left * right;
      case CalculatorOperation.divide:
        if (right == 0) return null;
        return left / right;
    }
  }

  String _format(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    var text = value.toStringAsFixed(8);
    text = text.replaceFirst(RegExp(r'0+$'), '');
    text = text.replaceFirst(RegExp(r'\.$'), '');
    return text;
  }
}

final calculatorProvider =
    NotifierProvider<CalculatorNotifier, CalculatorState>(
      CalculatorNotifier.new,
    );
