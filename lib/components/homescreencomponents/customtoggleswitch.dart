// lib/core/widgets/custom_toggle.dart
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class CustomToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String activeLabel;
  final String inactiveLabel;

  const CustomToggle({
    super.key,
    required this.value,
    required this.onChanged,
    this.activeLabel = 'ACTIVE',
    this.inactiveLabel = 'OFF',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          value ? activeLabel : inactiveLabel,
          style: TextStyle(
            color: value
                ? AppColors.brandGreen
                : (isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary),
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
        GestureDetector(
          onTap: () => onChanged(!value),
          child: Container(
            width: 32,
            height: 16,
            decoration: BoxDecoration(
              color: value
                  ? AppColors.brandGreen
                  : (isDark ? AppColors.darkInput : AppColors.lightInput),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Align(
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
