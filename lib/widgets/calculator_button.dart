import 'package:flutter/material.dart';

enum CalculatorButtonType { number, operator, action, equals }

class CalculatorButton extends StatelessWidget {
  final String label;
  final CalculatorButtonType type;
  final VoidCallback? onPressed;

  const CalculatorButton({
    super.key,
    required this.label,
    this.type = CalculatorButtonType.number,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Determine colors based on button type for M3 hierarchy
    Color backgroundColor;
    Color foregroundColor;

    switch (type) {
      case CalculatorButtonType.equals:
        backgroundColor = colorScheme.primaryContainer;
        foregroundColor = colorScheme.onPrimaryContainer;
        break;
      case CalculatorButtonType.operator:
        backgroundColor = colorScheme.secondaryContainer;
        foregroundColor = colorScheme.onSecondaryContainer;
        break;
      case CalculatorButtonType.action:
        backgroundColor = colorScheme.tertiaryContainer;
        foregroundColor = colorScheme.onTertiaryContainer;
        break;
      case CalculatorButtonType.number:
      default:
        // Using surfaceContainerLow for a subtle button look against the background
        backgroundColor = colorScheme.surfaceContainerLow;
        foregroundColor = colorScheme.onSurface;
        break;
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(24.0), // Modern rounded shape
        elevation: 0, // Flat design preferred for calculators
        child: InkWell(
          onTap: onPressed ?? () {},
          borderRadius: BorderRadius.circular(24.0),
          child: Center(
            child: Text(
              label,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: foregroundColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
