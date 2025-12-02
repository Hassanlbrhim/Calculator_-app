import 'package:equatable/equatable.dart';

class CalculatorState extends Equatable {
  final String displayValue; // The main big number (e.g., "120")
  final String history; // The small text above (e.g., "100 + 20")
  final bool
  shouldResetInput; // Flag to clear display on next number press (after an operator)

  const CalculatorState({
    this.displayValue = '0',
    this.history = '',
    this.shouldResetInput = false,
  });

  CalculatorState copyWith({
    String? displayValue,
    String? history,
    bool? shouldResetInput,
  }) {
    return CalculatorState(
      displayValue: displayValue ?? this.displayValue,
      history: history ?? this.history,
      shouldResetInput: shouldResetInput ?? this.shouldResetInput,
    );
  }

  @override
  List<Object> get props => [displayValue, history, shouldResetInput];
}
