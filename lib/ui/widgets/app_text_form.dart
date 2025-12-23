import 'package:flutter/material.dart';
import 'package:moviea_app/ui/common/app_colors.dart';

class AppTextForm extends StatelessWidget {
  final String? hintText;
  final TextEditingController? controller;
  final String? label;
  final String? Function(String?)? validator;
  final bool? isObscure;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  const AppTextForm({
    super.key,
    this.hintText,
    this.controller,
    this.label,
    this.validator,
    this.isObscure,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscure ?? false,
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        label: Text(label!, style: const TextStyle(color: kcDarkGreyColor)),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: kcPrimaryColor),
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(
              width: 1.5,
              color: kcDarkGreyColor.withOpacity(0.3),
            )),
        focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: kcPrimaryColor, width: 1.5)),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon!, color: kcPrimaryColor)
            : null,
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon!, color: kcPrimaryColor)
            : null,
      ),
    );
  }
}
