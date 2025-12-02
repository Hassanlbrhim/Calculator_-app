import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'calculator_state.dart';

class CalculatorCubit extends Cubit<CalculatorState> {
  CalculatorCubit() : super(const CalculatorState());

  double? _firstOperand;
  String? _operator;
  final _numberFormatter = NumberFormat("#,###.#####", "en_US");

  void numberPressed(String number) {
    if (state.shouldResetInput) {
      emit(state.copyWith(displayValue: number, shouldResetInput: false));
    } else {
      final current = state.displayValue;
      // Prevent multiple decimals
      if (number == '.' && current.contains('.')) return;
      // Prevent leading zeros unless it's "0."
      if (current == '0' && number != '.') {
        emit(state.copyWith(displayValue: number));
      } else {
        emit(state.copyWith(displayValue: '$current$number'));
      }
    }
  }

  void operatorPressed(String op) {
    // If we already have an operator and the user presses another,
    // we might want to calculate the intermediate result first.
    if (_firstOperand != null && _operator != null && !state.shouldResetInput) {
      equalsPressed(); // Calculate existing pair
      _operator = op; // Set new operator
      _firstOperand = double.tryParse(state.displayValue.replaceAll(',', ''));
      emit(
        state.copyWith(
          history: '${_format(_firstOperand!)} $op',
          shouldResetInput: true,
        ),
      );
    } else {
      _firstOperand = double.tryParse(state.displayValue.replaceAll(',', ''));
      _operator = op;
      emit(
        state.copyWith(
          history: '${state.displayValue} $op',
          shouldResetInput: true,
        ),
      );
    }
  }

  void equalsPressed() {
    if (_firstOperand == null || _operator == null) return;

    final secondOperand = double.tryParse(
      state.displayValue.replaceAll(',', ''),
    );
    if (secondOperand == null) return;

    double result = 0;
    try {
      switch (_operator) {
        case '+':
          result = _firstOperand! + secondOperand;
          break;
        case '-':
          result = _firstOperand! - secondOperand;
          break;
        case '×':
          result = _firstOperand! * secondOperand;
          break;
        case '÷':
          if (secondOperand == 0) {
            emit(state.copyWith(displayValue: 'Error', history: ''));
            _resetMemory();
            return;
          }
          result = _firstOperand! / secondOperand;
          break;
      }

      emit(
        state.copyWith(
          displayValue: _format(result),
          history: '', // Clear history or show full equation if desired
          shouldResetInput: true,
        ),
      );

      // Update first operand to be the result for chain calculations
      _firstOperand = result;
      _operator = null;
    } catch (e) {
      emit(state.copyWith(displayValue: 'Error'));
      _resetMemory();
    }
  }

  void clearPressed() {
    _resetMemory();
    emit(const CalculatorState());
  }

  void deletePressed() {
    if (state.shouldResetInput)
      return; // Don't delete if we just finished a calc
    final current = state.displayValue;
    if (current.length > 1) {
      emit(
        state.copyWith(displayValue: current.substring(0, current.length - 1)),
      );
    } else {
      emit(state.copyWith(displayValue: '0'));
    }
  }

  void toggleSign() {
    final current = double.tryParse(state.displayValue.replaceAll(',', ''));
    if (current != null) {
      emit(state.copyWith(displayValue: _format(current * -1)));
    }
  }

  void percentagePressed() {
    final current = double.tryParse(state.displayValue.replaceAll(',', ''));
    if (current != null) {
      emit(state.copyWith(displayValue: _format(current / 100)));
    }
  }

  void _resetMemory() {
    _firstOperand = null;
    _operator = null;
  }

  String _format(double value) {
    // Handle integer results cleanly (e.g., 5.0 -> 5)
    if (value % 1 == 0) {
      return _numberFormatter.format(value.toInt());
    }
    return _numberFormatter.format(value);
  }
}
