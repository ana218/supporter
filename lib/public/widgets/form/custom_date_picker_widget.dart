import 'dart:async';

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../const/date_time_format.dart';

Future<void> customDatePickerWidget(
  context, {
  ValueChanged<String>? selectedDate,
  ValueChanged<DateTime>? selectedDateTime,
  DateTime? initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) async {
  await showDatePicker(
    context: context,
    initialDate: initialDate ?? DateTime.now(),
    firstDate: firstDate ?? DateTime.parse("2010-01-01"),
    lastDate: lastDate ?? DateTime.parse("2090-01-01"),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.dark(
            primary: AppColors.app,
            onPrimary: AppColors.white,
            surface: AppColors.white,
            onSurface: AppColors.black,
          ),
          textButtonTheme: TextButtonThemeData(
            style: ButtonStyle(
              textStyle: WidgetStatePropertyAll(AppText.whiteS),
            ),
          ),
          dialogTheme: DialogThemeData(backgroundColor: AppColors.white),
        ),
        child: child!,
      );
    },
  ).then((value) async {
    if (value != null) {
      selectedDate?.call(
        await DateTimeFormat.formatDate(value, format: "yyyy-MM-dd"),
      );
      selectedDateTime?.call(value);
      // selectedDate.call(DateFormat("yyyy-MM-dd").format(value).toString());
    }
  });
}
