import 'package:flutter/material.dart';
import 'package:qaf/presentation/theme/app_colors.dart';
import 'package:qaf/presentation/theme/app_theme.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    required this.label,
    this.isFilled = false,
    this.readOnly = false,
    this.onTap,
    this.keyboardType,
    this.validator,
    this.onSaved,
    this.controller,
    this.initialValue,
    this.suffixIcon,
    this.maxLines
  }) : super(key: key);

  final String label;
  final bool isFilled;
  final bool readOnly;
  final void Function()? onTap;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final TextEditingController? controller;
  final String? initialValue;
  final Widget? suffixIcon;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
          primarySwatch: AppTheme.createMaterialColor(AppColors.primary)),
      child: TextFormField(
        initialValue: initialValue,
        controller: controller,
        onTap: onTap,
        readOnly: readOnly,
        decoration: InputDecoration(
          label: Text(label),
          filled: isFilled,
          suffixIcon: suffixIcon
        ),
        keyboardType: keyboardType,
        validator: validator,
        onSaved: onSaved,
        maxLines: maxLines,
      ),
    );
  }
}