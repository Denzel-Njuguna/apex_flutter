// lib/core/widgets/app_password_field.dart
import 'package:apex_flutter/constants/appcolors.dart';
import 'package:flutter/material.dart';
import 'appinputdecoration.dart';

class AppPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String? labelText;

  const AppPasswordField({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText,
  });

  @override
  State<AppPasswordField> createState() => _AppPasswordFieldState();
}

class _AppPasswordFieldState extends State<AppPasswordField> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller: widget.controller,
      obscureText: _obscurePassword,
      style: TextStyle(
        color: isDark ? Colors.white : Colors.black87,
        fontSize: 15,
      ),
      decoration: AppInputDecoration.get(
        hintText: widget.hintText,
        labelText: widget.labelText,
        isDark: isDark,
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: isDark ? AppColors.darkTextHint : AppColors.lightTextHint,
            size: 20,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
    );
  }
}
