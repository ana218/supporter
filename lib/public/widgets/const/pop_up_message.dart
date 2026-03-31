import 'package:flutter/material.dart';

import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_button.dart';

Future<bool?> popUpMessage(
  BuildContext context, {
  String? title,
  String? message,
  Widget? content,
  bool closePubUp = true,
  bool showCloseIcon = false,
  bool showCancel = true,
  String? submitText,
  String? cancelText,
  void Function()? onSubmit,
  void Function()? onCancel,
  Widget? icon,
  TextStyle? titleStyle,
  EdgeInsetsGeometry? contentPadding,
}) async {
  return await showDialog<bool>(
    context: context,
    barrierDismissible: closePubUp,
    builder: (ctx) => AlertDialog(
      alignment: Alignment.center,
      scrollable: true,
      backgroundColor: AppColors.white,
      title: title == null
          ? null
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[icon, const SizedBox(width: space10)],
                Center(
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: titleStyle ?? AppText.bodyL,
                  ),
                ),
                if (showCloseIcon) ...[
                  InkWell(
                    onTap: () => Navigator.of(context).pop(false),
                    child: Icon(Icons.close, color: AppColors.red),
                  ),
                ],
              ],
            ),
      titlePadding: const EdgeInsets.symmetric(
        horizontal: space15,
        vertical: space10,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(space10)),
      ),
      contentPadding:
          contentPadding ?? const EdgeInsets.symmetric(horizontal: space15),
      content: message != null
          ? Text(message, textAlign: TextAlign.center, style: AppText.bodyM)
          : content,
      actionsPadding: const EdgeInsets.symmetric(
        horizontal: space15,
        vertical: space10,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        if (onSubmit != null) ...[
          CustomButton(
            text: submitText ?? Strings.submit,
            buttonColor: AppColors.app,
            styleTextButton: AppText.bodyM,
            height: 40,
            width: 70,
            ontap: () {
              onSubmit();
              Navigator.of(context).pop(false);
            },
          ),
        ],
        if (showCancel) ...[
          CustomButton(
            text: cancelText ?? Strings.cancel,
            buttonColor: Colors.red,
            styleTextButton: AppText.bodyM,
            height: 40,
            width: 70,
            ontap: () {
              if (onCancel != null) onCancel();
              Navigator.of(context).pop(false);
            },
            // Navigator.maybePop(context)
          ),
        ],
      ],
    ),
  );
}
