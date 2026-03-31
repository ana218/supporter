import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../shared/images.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

class CustomImageWidget extends StatelessWidget {
  const CustomImageWidget({
    super.key,
    this.borderRadius,
    this.fit,
    this.width,
    this.height,
    this.boxShadow = false,
    this.condation = false,
    this.fullWidth = true,
    this.margin,
    this.assetImage,
    this.svgAsset,
    this.image,
    this.isbase64,
    this.file,
    this.padding,
    this.borderRadiusStyle,
    this.color,
    this.paddingType,
    this.onTap,
    this.stackWidget,
    this.stackAlignment,
    this.svgColor,
    this.marginType,
    this.opacity,
    this.fitStack,
    this.hasBorder = false,
    this.borderColor,
    this.borderWidth,
  });

  final double? borderRadius;
  final BoxFit? fit;
  final double? width;
  final bool fullWidth;
  final double? height;
  final double? margin;
  final double? padding;
  final bool boxShadow;
  final String? assetImage;
  final String? svgAsset;
  final Color? svgColor;
  final String? image;
  final String? isbase64;
  final File? file;
  final dynamic condation;
  final BorderRadiusGeometry? borderRadiusStyle;
  final Color? color;
  final EdgeInsetsGeometry? paddingType;
  final Function()? onTap;
  final Widget? stackWidget;
  final AlignmentGeometry? stackAlignment;
  final EdgeInsetsGeometry? marginType;
  final double? opacity;
  final StackFit? fitStack;
  final bool hasBorder;
  final Color? borderColor;
  final double? borderWidth;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      onTap: onTap,
      padding: padding ?? 0,
      paddingType: paddingType,
      borderRadius: borderRadius ?? space10,
      margin: margin,
      marginType: marginType,
      boxShadow: boxShadow,
      hasBorder: hasBorder,
      borderColor: borderColor,
      borderWidth: borderWidth,
      borderRadiusStyle: borderRadiusStyle,
      color: color ?? Colors.transparent,
      child: Stack(
        fit: fitStack ?? StackFit.loose,
        alignment: stackAlignment ?? AlignmentDirectional.topStart,
        children: [
          ClipRRect(
            borderRadius:
                borderRadiusStyle ??
                BorderRadius.circular(borderRadius ?? space10),
            child: Opacity(
              opacity: opacity ?? 1,
              child: svgAsset != null
                  ? SvgPicture.asset(
                      svgAsset!,
                      fit: fit ?? BoxFit.fill,
                      width: fullWidth ? width ?? double.infinity : width ?? 50,
                      height: height,
                      color: svgColor,
                      errorBuilder: (_, __, ___) => InkWell(
                        // onTap: () =>
                        //     OpenFile.open(base64Decode(isbase64!).toString()),
                        child: Image.asset(
                          assetImage ?? Images.placeHolderImage,
                          fit: fit ?? BoxFit.fill,
                          width: fullWidth
                              ? width ?? double.infinity
                              : width ?? 50,
                          height: height,
                        ),
                      ),
                    )
                  : isbase64 != null
                  ? Image.memory(
                      base64Decode(isbase64!),
                      fit: fit ?? BoxFit.fill,
                      width: fullWidth ? width ?? double.infinity : width ?? 50,
                      height: height,
                      errorBuilder: (_, __, ___) => InkWell(
                        // onTap: () =>
                        //     OpenFile.open(base64Decode(isbase64!).toString()),
                        child: Image.asset(
                          assetImage ?? Images.placeHolderImage,
                          fit: fit ?? BoxFit.fill,
                          width: fullWidth
                              ? width ?? double.infinity
                              : width ?? 50,
                          height: height,
                        ),
                      ),
                    )
                  : file != null
                  ? Image.file(
                      file!,
                      fit: fit ?? BoxFit.fill,
                      width: fullWidth ? width ?? double.infinity : width ?? 50,
                      height: height,
                      errorBuilder: (_, __, ___) => Image.asset(
                        assetImage ?? Images.placeHolderImage,
                        fit: fit ?? BoxFit.fill,
                        width: fullWidth
                            ? width ?? double.infinity
                            : width ?? 50,
                        height: height,
                      ),
                    )
                  : Image.network(
                      image ?? "",
                      fit: fit ?? BoxFit.fill,
                      width: fullWidth ? width ?? double.infinity : width ?? 50,
                      height: height,
                      errorBuilder: (_, __, ___) => Image.asset(
                        assetImage ?? Images.placeHolderImage,
                        fit: fit ?? BoxFit.fill,
                        width: fullWidth
                            ? width ?? double.infinity
                            : width ?? 50,
                        height: height,
                      ),
                    ),
            ),
          ),
          if (stackWidget != null) stackWidget!,
        ],
      ),
    );
  }
}
