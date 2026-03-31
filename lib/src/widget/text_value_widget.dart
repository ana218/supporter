import 'package:flutter/material.dart';

import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import 'pub_text_style.dart';

class TextValueWidget extends StatelessWidget {
  const TextValueWidget({
    super.key,
    required this.text,
    this.value,
    this.textStyle,
    this.valueStyle,
    this.mainAxisSize,
    this.mainAxisAlignment,
    this.valueWidget,
  });
  final String text;
  final String? value;
  final Widget? valueWidget;
  final TextStyle? textStyle;
  final TextStyle? valueStyle;
  final MainAxisSize? mainAxisSize;
  final MainAxisAlignment? mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: space5,
      mainAxisSize: mainAxisSize ?? MainAxisSize.max,
      mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
      children: [
        PubTextStyle(text, style: textStyle ?? AppText.labelS),
        valueWidget ??
            PubTextStyle(value ?? "", style: valueStyle ?? AppText.labelS),
      ],
    );
  }
}
