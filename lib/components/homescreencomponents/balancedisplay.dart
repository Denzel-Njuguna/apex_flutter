// lib/core/widgets/balance_display.dart
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class BalanceDisplay extends StatelessWidget {
  final String label;
  final String amount;
  final String currency;
  final String? decimalPart;

  const BalanceDisplay({
    super.key,
    required this.label,
    required this.amount,
    this.currency = 'KES',
    this.decimalPart,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: AppColors.brandGreen,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '$currency $amount',
              style: TextStyle(
                color: textColor,
                fontSize: 48,
                fontWeight: FontWeight.w800,
                letterSpacing: -1.5,
                height: 1,
              ),
            ),
            if (decimalPart != null) ...[
              const SizedBox(width: 4),
              Text(
                decimalPart!,
                style: TextStyle(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                  fontSize: 22,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
