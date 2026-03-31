import 'package:flutter/material.dart';

import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import 'pub_text_style.dart';

class RowWithExpandValueWidget extends StatelessWidget {
  const RowWithExpandValueWidget({
    super.key,
    this.title,
    this.value,
    this.valueWidget,
    this.isLast = false,
    this.crossAxisAlignment,
  });
  final String? title;
  final String? value;
  final Widget? valueWidget;
  final bool isLast;
  final CrossAxisAlignment? crossAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      children: [
        Row(
          spacing: space5,
          crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
          children: [
            Expanded(child: PubTextStyle(title, style: AppText.labelS)),
            Expanded(flex: 3, child: valueWidget ?? PubTextStyle(value)),
          ],
        ),
        if (!isLast) Divider(height: 1, thickness: 1, color: AppColors.grey1),
      ],
    );
  }
}
