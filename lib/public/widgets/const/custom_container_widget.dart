import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/theme.dart';

class CustomContainerWidget extends StatelessWidget {
  const CustomContainerWidget({
    super.key,
    this.child,
    this.borderRadius,
    this.onTap,
    this.width,
    this.height,
    this.color,
    this.borderColor,
    this.padding,
    this.margin,
    this.alignment,
    this.hasBorder = false,
    this.boxShadow = false,
    this.isGradient = false,
    this.borderRadiusStyle,
    this.marginType,
    this.paddingType,
    this.borderWidth,
  });
  final Widget? child;
  final double? borderRadius;
  final double? width;
  final double? height;
  final double? padding;
  final double? margin;
  final Color? color;
  final Color? borderColor;
  final bool hasBorder;
  final bool boxShadow;
  final bool isGradient;
  final AlignmentGeometry? alignment;
  final Function()? onTap;
  final BorderRadiusGeometry? borderRadiusStyle;
  final EdgeInsetsGeometry? marginType;
  final EdgeInsetsGeometry? paddingType;
  final double? borderWidth;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: paddingType ?? EdgeInsets.all(padding ?? space15),
        margin: marginType ?? EdgeInsets.all(margin ?? 0),
        alignment: alignment,
        decoration: BoxDecoration(
          color: isGradient == true ? null : color ?? AppColors.white,
          gradient: isGradient == true
              ? LinearGradient(
                  colors: [AppColors.gradientApp, AppColors.blackColor],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                )
              : null,
          border: hasBorder
              ? Border.all(
                  color: borderColor ?? AppColors.grey,
                  width: borderWidth ?? 1.0,
                )
              : null,
          borderRadius:
              borderRadiusStyle ??
              BorderRadius.circular(borderRadius ?? space10),
          boxShadow: boxShadow == true
              ? [
                  BoxShadow(
                    color: AppColors.grey,
                    blurRadius: 1,
                    spreadRadius: .05,
                  ),
                ]
              : null,
        ),
        child: child,
      ),
    );
  }
}
