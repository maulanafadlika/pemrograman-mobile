import 'package:bank_sampah_nasabah/config/app_spacing.dart';
import 'package:bank_sampah_nasabah/config/app_strings.dart';
import 'package:bank_sampah_nasabah/widgets/labeled_text_field.dart';
import 'package:flutter/material.dart';

/// Field password berlabel dengan ikon mata tampil/sembunyi
/// (Figma mk/Input 9:729, ikonMata).
class FieldPassword extends StatefulWidget {
  const FieldPassword({
    super.key,
    required this.label,
    required this.controller,
    this.placeholder,
    this.errorText,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.textInputAction,
  });

  final String label;
  final TextEditingController controller;
  final String? placeholder;
  final String? errorText;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputAction? textInputAction;

  @override
  State<FieldPassword> createState() => _FieldPasswordState();
}

class _FieldPasswordState extends State<FieldPassword> {
  bool _sembunyikan = true;

  @override
  Widget build(BuildContext context) {
    return LabeledTextField(
      label: widget.label,
      placeholder: widget.placeholder,
      controller: widget.controller,
      errorText: widget.errorText,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      obscureText: _sembunyikan,
      textInputAction: widget.textInputAction,
      suffixIcon: IconButton(
        iconSize: AppSpacing.iconSize,
        tooltip: _sembunyikan
            ? AppStrings.tampilkanPassword
            : AppStrings.sembunyikanPassword,
        icon: Icon(
          _sembunyikan
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
        ),
        onPressed: () => setState(() => _sembunyikan = !_sembunyikan),
      ),
    );
  }
}
