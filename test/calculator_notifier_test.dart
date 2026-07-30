import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nike_tc/screens/calculator/calculator_notifier.dart';
import 'package:nike_tc/screens/calculator/calculator_state.dart';

void main() {
  test('performs basic arithmetic with Riverpod notifier', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final calculator = container.read(calculatorProvider.notifier);

    calculator.inputDigit('1');
    calculator.inputDigit('2');
    calculator.setOperation(CalculatorOperation.add);
    calculator.inputDigit('3');
    calculator.calculate();

    expect(container.read(calculatorProvider).display, '15');
  });

  test('handles division by zero', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final calculator = container.read(calculatorProvider.notifier);
    calculator.inputDigit('8');
    calculator.setOperation(CalculatorOperation.divide);
    calculator.inputDigit('0');
    calculator.calculate();

    expect(container.read(calculatorProvider).display, 'Error');
  });
}
