import 'package:flutter/material.dart';

import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.text,
    required this.ontap,
    this.icon,
    this.styleTextButton,
    this.buttonWhite = false,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.buttonColor,
    this.borderColor,
    this.hasBorder = false,
    this.borderRadius = 10,
    this.isGradient = false,
    this.condation = false,
    this.boxShadow = false,
  });

  final String? text;
  final void Function()? ontap;
  final double? width;
  final double? height;
  final Widget? icon;
  final TextStyle? styleTextButton;

  final bool? buttonWhite;
  final bool? isGradient;
  final bool? hasBorder;
  final double borderRadius;
  final double? margin;
  final double? padding;
  final bool boxShadow;

  final Color? buttonColor;
  final bool condation;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return condation
        ? Center(child: CircularProgressIndicator(color: AppColors.app))
        : CustomContainerWidget(
            onTap: ontap,
            width: width ?? double.infinity,
            height: height ?? 50,
            alignment: Alignment.center,
            boxShadow: boxShadow,
            margin: margin ?? 0,
            padding: padding ?? 0,
            hasBorder: hasBorder ?? false,
            borderRadius: borderRadius,
            borderColor: borderColor,
            color:
                buttonColor ??
                (Strings.darkMode
                    ? AppColors.app
                    : isGradient == true
                    ? null
                    : buttonWhite == true
                    ? AppColors.white
                    : AppColors.app),
            isGradient: Strings.darkMode ? false : isGradient ?? false,
            child: Row(
              spacing: space5,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[icon!],
                if (text != null) ...[
                  Flexible(
                    child: Text(
                      text!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          styleTextButton ??
                          (Strings.darkMode
                              ? AppText.bodyM
                              : buttonWhite == true
                              ? AppText.titleM
                              : AppText.whiteM),
                    ),
                  ),
                ],
              ],
            ),
          );
  }
}
