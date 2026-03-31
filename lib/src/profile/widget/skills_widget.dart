import 'package:flutter/material.dart';

import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';

class SkillsWidget extends StatelessWidget {
  const SkillsWidget({super.key, required this.text, this.color});
  final String text;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      boxShadow: false,
      borderRadius: 100,
      paddingType: EdgeInsets.symmetric(horizontal: space10, vertical: 3),
      color: color,
      child: PubTextStyle(
        text,
        style: AppText.bodyS.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }
}
