import 'package:flutter/material.dart';

class CalculatorDisplay extends StatelessWidget {
  final String displayText;
  final String secondaryText;

  const CalculatorDisplay({
    super.key,
    this.displayText = '0',
    this.secondaryText = '',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      // Using surfaceContainerHighest for a subtle tonal shift from the main background
      color: colorScheme.surfaceContainerHighest,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Secondary text (e.g., previous operation history)
          if (secondaryText.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                secondaryText,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant.withOpacity(0.7),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          // Main display text
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              displayText,
              style: theme.textTheme.displayLarge?.copyWith(
                color: colorScheme.onSurface,
              ),
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
