// lib/core/widgets/app_top_bar.dart
import 'package:flutter/material.dart';
import '../../constants/appcolors.dart';

class AppTopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onMenuTap;
  final String? avatarImageUrl;
  final Widget? leading;
  final List<Widget>? actions;

  const AppTopBar({
    super.key,
    required this.title,
    this.onMenuTap,
    this.avatarImageUrl,
    this.leading,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SliverAppBar(
      pinned: true,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      elevation: 0,
      titleSpacing: 0,
      toolbarHeight: 60,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            leading ??
                GestureDetector(
                  onTap: onMenuTap,
                  child: Icon(
                    Icons.menu,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                    size: 24,
                  ),
                ),
            Text(
              title,
              style: TextStyle(
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: 4,
              ),
            ),
            actions != null && actions!.isNotEmpty
                ? Row(children: actions!)
                : _buildDefaultAvatar(isDark),
          ],
        ),
      ),
      automaticallyImplyLeading: false,
    );
  }

  Widget _buildDefaultAvatar(bool isDark) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
      ),
      child: Icon(
        Icons.person,
        color: isDark
            ? AppColors.darkTextSecondary
            : AppColors.lightTextSecondary,
      ),
    );
  }
}
