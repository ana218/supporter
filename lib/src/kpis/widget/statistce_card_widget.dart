import 'package:flutter/material.dart';

import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';

class StatistceCardWidget extends StatelessWidget {
  const StatistceCardWidget({
    super.key,
    required this.title,
    this.value,
    this.valueColor,
  });

  final String title;
  final String? value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      borderRadius: space5,
      child: Column(
        spacing: space10,
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PubTextStyle(title, style: AppText.bodyM),
          PubTextStyle(
            value,
            style: AppText.greenB.copyWith(fontSize: 20, color: valueColor),
          ),
        ],
      ),
    );
  }
}
