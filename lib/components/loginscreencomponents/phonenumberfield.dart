// lib/core/widgets/phone_number_field.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'appinputdecoration.dart';
import '../../constants/appcolors.dart';

class PhoneNumberField extends StatelessWidget {
  final TextEditingController controller;
  final String countryCode;

  const PhoneNumberField({
    super.key,
    required this.controller,
    this.countryCode = '+254',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkInput : AppColors.lightInput,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            ),
          ),
          child: Text(
            countryCode,
            style: TextStyle(
              color: AppColors.brandGreen,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextFormField(
            controller: controller,
            style: TextStyle(
              color: isDark ? Colors.white : Colors.black87,
              fontSize: 15,
            ),
            decoration: AppInputDecoration.get(
              hintText: '700 000 000',
              isDark: isDark,
            ),
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(9),
            ],
          ),
        ),
      ],
    );
  }
}

// This is the StatefulWidget (the configurable part)
class Emailfield extends StatefulWidget {
  // These are the properties you can pass to the widget
  final TextEditingController controller;
  final String hintText;
  final String? labelText;

  // Constructor with required parameters
  const Emailfield({
    super.key,
    required this.controller,
    required this.hintText,
    this.labelText,
  });

  @override
  State<Emailfield> createState() => _EmailfieldState();
}

// This is the State (the mutable/behavior part)
class _EmailfieldState extends State<Emailfield> {
  @override
  Widget build(BuildContext context) {
    final isdark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller:
          widget.controller, // ← widget gives access to Emailfield's properties
      style: TextStyle(
        color: isdark ? Colors.white : Colors.black87,
        fontSize: 15,
      ),
      decoration: AppInputDecoration.get(
        hintText: widget.hintText, // ← accessing passed property
        labelText: widget.labelText, // ← accessing passed property
        isDark: isdark,
      ),
    );
  }
}
