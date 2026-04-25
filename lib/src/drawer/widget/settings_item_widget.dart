import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/theme/theme.dart';

class SettingsItemWidget extends StatelessWidget {
  const SettingsItemWidget({
    super.key,
    this.image,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconColor,
    this.widget,
    this.ontap,
    this.arrow,
    this.rowView = true,
    this.isLast = false,
    this.titleColor,
  });

  final String? image;
  final String title;
  final String? subtitle;
  final IconData? icon;
  final Color? iconColor;
  final Widget? widget;
  final Widget? arrow;
  final VoidCallback? ontap;
  final bool? rowView;
  final bool? isLast;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: rowView == true
          ? Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          icon != null
                              ? Icon(
                                  icon,
                                  color: iconColor ?? AppColors.black,
                                  size: 20,
                                )
                              : widget ??
                                    Image.asset(image ?? "", fit: BoxFit.fill),
                          const SizedBox(width: space10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: AppText.bodyM.copyWith(
                                    color: titleColor,
                                  ),
                                ),
                                if (subtitle != null)
                                  Text(subtitle ?? "", style: AppText.greyS),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    arrow ??
                        widget ??
                        Icon(
                          EasyLocalization.of(
                                    context,
                                  )!.currentLocale!.languageCode !=
                                  const Locale('en').languageCode
                              ? Icons.keyboard_arrow_left_rounded
                              : Icons.keyboard_arrow_right_rounded,
                          color: AppColors.app,
                        ),
                  ],
                ),
                if (isLast == false) ...[
                  const SizedBox(height: space10),
                  Divider(height: 1, thickness: 1, color: AppColors.grey1),
                  const SizedBox(height: space10),
                ],
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                icon != null
                    ? Icon(icon, size: 30, color: AppColors.app)
                    : widget ?? Image.asset(image ?? "", fit: BoxFit.fill),
                Text(
                  title,
                  style: AppText.bodyM.copyWith(
                    color: titleColor ?? AppColors.white,
                  ),
                ),
                if (subtitle != null)
                  Text(subtitle ?? "", style: AppText.greyS),
              ],
            ),
    );
  }
}
