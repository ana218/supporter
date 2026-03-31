import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';

class MessageToast {
  static void showSnackbar(
    String message, {
    bool isError = false,
    bool useAction = false,
    Duration duration = const Duration(seconds: 1),
    double? fontSize,
    Color? textColor,
    Color? backgroundColor,
  }) {
    Strings.messengerKey.currentState?.showSnackBar(
      SnackBar(
        backgroundColor: isError ? AppColors.pink : AppColors.green,
        content: Text(
          message,
          style: Strings.darkMode ? AppText.bodyL : AppText.whiteL,
        ),
        // behavior: SnackBarBehavior.floating,
        // margin: EdgeInsets.all(space15),
        duration: duration,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(space10),
        ),
        action: !useAction
            ? null
            : SnackBarAction(
                label: Strings.ok,
                textColor: Strings.darkMode
                    ? AppColors.black
                    : isError
                    ? AppColors.pink
                    : AppColors.green,
                backgroundColor: AppColors.white,
                onPressed: () {
                  Strings.messengerKey.currentState?.removeCurrentSnackBar();
                },
              ),
      ),
    );
  }

  static void showToast(
    String message, {
    bool isError = false,
    bool isSuccess = false,
    Toast? toastLength = Toast.LENGTH_LONG,
    ToastGravity? toastGravity = ToastGravity.BOTTOM,
    double? fontSize,
    Color? textColor,
    Color? backgroundColor = Colors.black,
  }) {
    Color? bgColor;
    if (isError == true) {
      bgColor = Colors.red;
    } else if (isSuccess == true) {
      bgColor = Colors.green;
    }
    if (backgroundColor != null && (isError == false) && (isSuccess == false)) {
      // bgColor = backgroundColor ?? Colors.black;
      bgColor = Colors.black;
    }
    Fluttertoast.showToast(
      msg: message,
      toastLength: toastLength,
      gravity: toastGravity,
      fontSize: fontSize,
      textColor: textColor,
      backgroundColor: bgColor,
    );
  }
}
