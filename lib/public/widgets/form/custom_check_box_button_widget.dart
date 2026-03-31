import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import '../const/custom_image_widget.dart';

class CustomCheckboxButtonWidget extends StatelessWidget {
  const CustomCheckboxButtonWidget({
    super.key,
    required this.value,
    this.title,
    this.subTitle,
    this.icon,
    this.onTap,
    this.image,
    this.imageWidth,
    this.imageHeight,
    this.titleStyle,
    this.crossAxisAlignment,
  });

  final bool value;
  final String? title;
  final Widget? subTitle;
  final String? image;
  final Widget? icon;
  final double? imageWidth;
  final double? imageHeight;
  final void Function(bool? newValue)? onTap;
  final TextStyle? titleStyle;
  final CrossAxisAlignment? crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: space10,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: Checkbox(
            activeColor: AppColors.app,
            checkColor: AppColors.white,
            splashRadius: 0.1,
            tristate: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(3),
            ),
            side: BorderSide(color: AppColors.app),
            value: value,
            onChanged: onTap,
          ),
        ),
        if (image != null) ...[
          CustomImageWidget(
            width: imageWidth ?? 50,
            height: imageHeight ?? 40,
            // padding: 3,
            // boxShadow: false,
            color: AppColors.whiteColor,
            borderRadius: space5,
            assetImage: image,
          ),
        ],
        if (icon != null) icon!,
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (title != null)
                Text(
                  title ?? '',
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle ?? AppText.bodyM,
                ),
              if (subTitle != null) ...[subTitle!],
            ],
          ),
        ),
      ],
    );
  }
}
