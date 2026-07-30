import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'calculator_notifier.dart';
import 'calculator_state.dart';

@RoutePage()
class CalculatorPage extends ConsumerWidget {
  const CalculatorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calculatorProvider);
    final calculator = ref.read(calculatorProvider.notifier);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: AppBar(
        title: const Text(
          'CALCULATOR',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text(
                      state.display,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontWeight: FontWeight.w300,
                            color: state.error != null
                                ? scheme.error
                                : scheme.onSurface,
                          ),
                      textAlign: TextAlign.right,
                      maxLines: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _ButtonGrid(
                onDigit: calculator.inputDigit,
                onDecimal: calculator.inputDecimal,
                onClear: calculator.clear,
                onToggleSign: calculator.toggleSign,
                onPercent: calculator.percent,
                onOperation: calculator.setOperation,
                onEquals: calculator.calculate,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ButtonGrid extends StatelessWidget {
  const _ButtonGrid({
    required this.onDigit,
    required this.onDecimal,
    required this.onClear,
    required this.onToggleSign,
    required this.onPercent,
    required this.onOperation,
    required this.onEquals,
  });

  final ValueChanged<String> onDigit;
  final VoidCallback onDecimal;
  final VoidCallback onClear;
  final VoidCallback onToggleSign;
  final VoidCallback onPercent;
  final ValueChanged<CalculatorOperation> onOperation;
  final VoidCallback onEquals;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    Widget digit(String label) => _CalcButton(
          label: label,
          onPressed: () => onDigit(label),
          background: scheme.secondaryContainer,
          foreground: scheme.onSecondaryContainer,
        );

    Widget op(String label, CalculatorOperation operation) => _CalcButton(
          label: label,
          onPressed: () => onOperation(operation),
          background: scheme.primary,
          foreground: scheme.onPrimary,
        );

    Widget fn(String label, VoidCallback onPressed) => _CalcButton(
          label: label,
          onPressed: onPressed,
          background: scheme.tertiaryContainer,
          foreground: scheme.onTertiaryContainer,
        );

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: fn('AC', onClear)),
            Expanded(child: fn('+/-', onToggleSign)),
            Expanded(child: fn('%', onPercent)),
            Expanded(child: op('÷', CalculatorOperation.divide)),
          ],
        ),
        Row(
          children: [
            Expanded(child: digit('7')),
            Expanded(child: digit('8')),
            Expanded(child: digit('9')),
            Expanded(child: op('×', CalculatorOperation.multiply)),
          ],
        ),
        Row(
          children: [
            Expanded(child: digit('4')),
            Expanded(child: digit('5')),
            Expanded(child: digit('6')),
            Expanded(child: op('−', CalculatorOperation.subtract)),
          ],
        ),
        Row(
          children: [
            Expanded(child: digit('1')),
            Expanded(child: digit('2')),
            Expanded(child: digit('3')),
            Expanded(child: op('+', CalculatorOperation.add)),
          ],
        ),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _CalcButton(
                label: '0',
                onPressed: () => onDigit('0'),
                background: scheme.secondaryContainer,
                foreground: scheme.onSecondaryContainer,
              ),
            ),
            Expanded(
              child: _CalcButton(
                label: '.',
                onPressed: onDecimal,
                background: scheme.secondaryContainer,
                foreground: scheme.onSecondaryContainer,
              ),
            ),
            Expanded(
              child: _CalcButton(
                label: '=',
                onPressed: onEquals,
                background: scheme.primary,
                foreground: scheme.onPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CalcButton extends StatelessWidget {
  const _CalcButton({
    required this.label,
    required this.onPressed,
    required this.background,
    required this.foreground,
  });

  final String label;
  final VoidCallback onPressed;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: SizedBox(
        height: 72,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: background,
            foregroundColor: foreground,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            textStyle: Theme.of(context).textTheme.headlineSmall,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
