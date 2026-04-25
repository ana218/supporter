import 'package:flutter/material.dart';
import '../../../../../public/theme/app_colors.dart';
import '../../../../../public/theme/app_text.dart';

class CustomDropdownField extends StatelessWidget {
  final String label;
  final String hint;
  final List<String> items;
  final String? value;
  final Function(String?) onChanged;
  final bool isRequired;
  final Widget? prefixIcon;

  const CustomDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.value,
    this.isRequired = false,
    this.prefixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: AppText.greyS.copyWith(fontSize: 12)),
            if (isRequired)
              Text(' *', style: AppText.redS.copyWith(fontSize: 12)),
          ],
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: value,
          onChanged: onChanged,
          validator: isRequired
              ? (v) => (v == null || v.isEmpty) ? 'Required' : null
              : null,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.grey),
          dropdownColor: AppColors.black,
          style: AppText.whiteS,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppText.greyS.copyWith(fontWeight: FontWeight.normal),
            filled: true,
            fillColor: AppColors.black,
            prefixIcon: prefixIcon,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.app),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.red),
            ),
          ),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: AppText.whiteS),
            );
          }).toList(),
        ),
      ],
    );
  }
}
