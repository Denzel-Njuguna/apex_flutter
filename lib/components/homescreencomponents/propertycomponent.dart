// this contains the information about the tenant unit
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class PropertyCard extends StatelessWidget {
  final String unitName;
  final String location;
  final IconData? icon;

  const PropertyCard({
    super.key,
    required this.unitName,
    required this.location,
    this.icon,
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
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            color: isDark ? AppColors.darkInput : AppColors.lightInput,
            child: Icon(
              icon ?? Icons.domain,
              color: AppColors.brandGreen,
              size: 28,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  unitName,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  location,
                  style: TextStyle(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
