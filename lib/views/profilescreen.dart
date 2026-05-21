import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:apex_flutter/theme_manager.dart';
import 'package:apex_flutter/app_theme.dart';

class Profilescreen extends StatelessWidget {
  const Profilescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeManager = Provider.of<ThemeManager>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentMode = themeManager.currentThemeMode;

    return Scaffold(
      appBar: AppBar(title: const Text('Theme Settings')),
      body: ListView(
        children: [
          _buildThemeOption(
            context: context,
            title: 'Light Mode',
            icon: Icons.light_mode,
            isSelected: currentMode == AppThemeMode.light,
            onTap: () => themeManager.setthememode(AppThemeMode.light),
            isDark: isDark,
          ),
          _buildThemeOption(
            context: context,
            title: 'Dark Mode',
            icon: Icons.dark_mode,
            isSelected: currentMode == AppThemeMode.dark,
            onTap: () => themeManager.setthememode(AppThemeMode.dark),
            isDark: isDark,
          ),
          _buildThemeOption(
            context: context,
            title: 'Use System Settings',
            icon: Icons.settings_brightness,
            isSelected: currentMode == AppThemeMode.system,
            onTap: () => themeManager.setthememode(AppThemeMode.system),
            isDark: isDark,
          ),
        ],
      ),
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected
              ? AppTheme.lightTheme.colorScheme.primary
              : (isDark ? Colors.white70 : Colors.black54),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected
                ? AppTheme.lightTheme.colorScheme.primary
                : (isDark ? Colors.white : Colors.black87),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: isSelected
            ? Icon(
                Icons.check_circle,
                color: AppTheme.lightTheme.colorScheme.primary,
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}
