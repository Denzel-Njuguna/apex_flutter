// lib/core/widgets/app_checkbox.dart
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget label;

  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => onChanged(!value),
          child: Container(
            width: 20,
            height: 20,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: value
                  ? AppColors.brandGreen
                  : (isDark ? AppColors.darkInput : AppColors.lightInput),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: value ? AppColors.brandGreen : borderColor,
                width: 1.5,
              ),
            ),
            child: value
                ? const Icon(Icons.check, size: 13, color: Colors.white)
                : null,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: label),
      ],
    );
  }
}
