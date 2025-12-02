import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/calculator_cubit.dart';
import '../logic/calculator_state.dart';
import '../widgets/calculator_button.dart';
import '../widgets/calculator_display.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CalculatorCubit>();

    // Helper to map buttons to actions
    void onButtonPressed(String label, CalculatorButtonType type) {
      switch (type) {
        case CalculatorButtonType.number:
          if (label == '.') {
            cubit.numberPressed('.');
          } else if (label == '⌫') {
            cubit.deletePressed();
          } else {
            cubit.numberPressed(label);
          }
          break;
        case CalculatorButtonType.operator:
          cubit.operatorPressed(label);
          break;
        case CalculatorButtonType.equals:
          cubit.equalsPressed();
          break;
        case CalculatorButtonType.action:
          if (label == 'C') cubit.clearPressed();
          if (label == '±') cubit.toggleSign();
          if (label == '%') cubit.percentagePressed();
          break;
      }
    }

    final List<Map<String, dynamic>> buttons = [
      {'l': 'C', 't': CalculatorButtonType.action},
      {'l': '±', 't': CalculatorButtonType.action},
      {'l': '%', 't': CalculatorButtonType.action},
      {'l': '÷', 't': CalculatorButtonType.operator},
      {'l': '7', 't': CalculatorButtonType.number},
      {'l': '8', 't': CalculatorButtonType.number},
      {'l': '9', 't': CalculatorButtonType.number},
      {'l': '×', 't': CalculatorButtonType.operator},
      {'l': '4', 't': CalculatorButtonType.number},
      {'l': '5', 't': CalculatorButtonType.number},
      {'l': '6', 't': CalculatorButtonType.number},
      {'l': '-', 't': CalculatorButtonType.operator},
      {'l': '1', 't': CalculatorButtonType.number},
      {'l': '2', 't': CalculatorButtonType.number},
      {'l': '3', 't': CalculatorButtonType.number},
      {'l': '+', 't': CalculatorButtonType.operator},
      {'l': '.', 't': CalculatorButtonType.number},
      {'l': '0', 't': CalculatorButtonType.number},
      {'l': '⌫', 't': CalculatorButtonType.number},
      {'l': '=', 't': CalculatorButtonType.equals},
    ];

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets. only( left: 6, right: 6, ),
          child: Column(
            children: [
              // Display Area - Listens to State Changes
              Expanded(
                flex: 25,
                child: BlocBuilder<CalculatorCubit, CalculatorState>(
                  builder: (context, state) {
                    return CalculatorDisplay(
                      displayText: state.displayValue,
                      secondaryText: state.history,
                    );
                  },
                ),
              ),
              // Button Grid
              Expanded(
                flex: 70,
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: buttons.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1.0,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                  ),
                  itemBuilder: (context, index) {
                    final btn = buttons[index];
                    return CalculatorButton(
                      label: btn['l'],
                      type: btn['t'],
                      onPressed: () => onButtonPressed(btn['l'], btn['t']),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
