// THIS CONTAINS THE NEXT DUE DATE
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final Widget? badge;
  final IconData? backgroundIcon;
  final Widget? customContent;

  const InfoCard({
    super.key,
    required this.label,
    required this.value,
    this.badge,
    this.backgroundIcon,
    this.customContent,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
      ),
      child: Stack(
        children: [
          customContent ??
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  ?badge,
                ],
              ),
          if (backgroundIcon != null)
            Positioned(
              right: -10,
              top: -10,
              child: Icon(
                backgroundIcon,
                size: 80,
                color: (isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary),
              ),
            ),
        ],
      ),
    );
  }
}
