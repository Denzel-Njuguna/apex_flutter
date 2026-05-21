// lib/core/widgets/app_form_label.dart
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class AppFormLabel extends StatelessWidget {
  final String text;
  final bool isDark;

  const AppFormLabel({super.key, required this.text, this.isDark = false});

  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        isDark || Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(
          color: isDarkMode
              ? AppColors.darkTextSecondary
              : AppColors.lightTextSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
