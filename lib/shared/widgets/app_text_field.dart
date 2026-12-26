import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_field_frame.dart';

/// Reusable Material 3 text form field.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onFieldSubmitted,
    this.enabled = true,
    this.inputFormatters,
    this.prefixText,
    this.autofocus = false,
    this.maxLines = 1,
    this.isRequired = false,
  });

  final TextEditingController controller;
  final String label;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final bool enabled;
  final List<TextInputFormatter>? inputFormatters;
  final String? prefixText;
  final bool autofocus;
  final int maxLines;

  /// Marks the label; checking the value is up to [validator].
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return AppFieldFrame(
      label: label,
      isRequired: isRequired,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        validator: validator,
        onFieldSubmitted: onFieldSubmitted,
        enabled: enabled,
        inputFormatters: inputFormatters,
        autofocus: autofocus,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hintText,
          prefixText: prefixText,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
