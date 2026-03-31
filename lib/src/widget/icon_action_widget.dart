import 'package:flutter/material.dart';

import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_container_widget.dart';
import 'pub_text_style.dart';

class IconActionWidget extends StatelessWidget {
  const IconActionWidget({
    super.key,
    this.width,
    this.height,
    this.size,
    this.icon,
    this.onTap,
    this.color,
    this.text,
  });
  final double? width;
  final double? height;
  final double? size;
  final String? text;
  final IconData? icon;
  final Function()? onTap;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      width: width,
      height: height,
      padding: 0,
      borderRadius: space5,
      boxShadow: false,
      color: Colors.transparent,
      onTap: onTap,
      alignment: Alignment.center,
      child: Row(
        spacing: space10,
        children: [
          Icon(icon, size: size, color: color ?? AppColors.app),
          if (text != null) PubTextStyle(text),
        ],
      ),
    );
  }
}
