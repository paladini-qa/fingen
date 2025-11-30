import 'package:flutter/material.dart';
import '../utils/formatters.dart';

class BalanceDisplay extends StatelessWidget {
  final double balance;

  const BalanceDisplay({
    super.key,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isNegative = balance < 0;

    return Card(
      elevation: 2,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: isNegative
                ? [Colors.red.shade400, Colors.red.shade600]
                : [theme.colorScheme.primaryContainer, theme.colorScheme.primary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saldo Total',
              style: theme.textTheme.titleMedium?.copyWith(
                color: isNegative ? Colors.white : theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              Formatters.formatCurrency(balance),
              style: theme.textTheme.headlineMedium?.copyWith(
                color: isNegative ? Colors.white : theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


