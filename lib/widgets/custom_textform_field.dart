import 'package:flutter/material.dart';

class CustomTextformField extends StatelessWidget {
  const CustomTextformField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.icon,
    this.suffixIcon,
    this.prefixIcon,
    this.obscureText = false,
    this.autovalidateMode,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.contentPadding = const EdgeInsets.only(bottom: 5),
    this.border,
  });

  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final Widget? icon;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final bool obscureText;
  final AutovalidateMode? autovalidateMode;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final EdgeInsetsGeometry contentPadding;
  final InputBorder? border;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        textCapitalization: textCapitalization,
        autovalidateMode:
            autovalidateMode ?? AutovalidateMode.onUserInteraction,
        validator: validator,
        style: const TextStyle(fontSize: 12, color: Colors.black87),
        decoration: InputDecoration(
          icon: icon,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          labelText: labelText,
          hintText: hintText,
          hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF555555)),
          errorStyle: const TextStyle(fontSize: 12, height: 1.1),
          isDense: true,
          contentPadding: contentPadding,
          border: border,
        ),
      ),
    );
  }
}
