import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../theme/ord_theme.dart';
import '../theme/ord_tokens.dart';

class OrdFormField extends StatelessWidget {
  const OrdFormField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType,
    this.validator,
    this.maxLines = 1,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: OrdSpace.md),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 14, fontFeatures: kTabularFigures),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          fillColor: OrdColors.surface,
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(OrdRadius.md),
            borderSide: const BorderSide(color: OrdColors.borderStrong),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(OrdRadius.md),
            borderSide: const BorderSide(color: OrdColors.border),
          ),
        ),
      ),
    );
  }
}

String? ordRequired(String? value) =>
    value == null || value.trim().isEmpty ? 'Required' : null;

String? ordPositiveInt(String? value) {
  final parsed = int.tryParse(value ?? '');
  return parsed == null || parsed <= 0 ? 'Enter a whole number above zero' : null;
}

String? ordNonNegativeInt(String? value) {
  final parsed = int.tryParse(value ?? '');
  return parsed == null || parsed < 0 ? 'Enter zero or a positive whole number' : null;
}

String? ordOptionalNumber(String? value) {
  if (value == null || value.trim().isEmpty) return null;
  final parsed = double.tryParse(value);
  return parsed == null || !parsed.isFinite ? 'Enter a valid number' : null;
}

String? ordBlankToNull(String value) {
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

String ordDate(DateTime value) => DateFormat('yyyy-MM-dd').format(value);

DateTime? ordParseDate(String value) => DateTime.tryParse(value.trim());
