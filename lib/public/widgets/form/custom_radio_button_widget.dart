import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';

class CustomRadioButtonWidget extends StatelessWidget {
  const CustomRadioButtonWidget({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    this.selectedValue,
    this.onChanged,
  });

  final String title;
  final String? subtitle;
  final String value;
  final String? selectedValue;
  final Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: Radio<String>(
            value: value,
            groupValue: selectedValue,
            onChanged: onChanged,
            activeColor: AppColors.app,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: AppText.bodyM),
              if (subtitle != null) Text(subtitle!, style: AppText.bodyS),
            ],
          ),
        ),
      ],
    );
  }
}
