import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

TimeOfDay time = const TimeOfDay(hour: 0, minute: 00);

customTimePickerWidget(context, timeController) async {
  TimeOfDay? newTime = await showTimePicker(
    context: context,
    initialTime: time.replacing(hour: time.hourOfPeriod),
    builder: (context, child) {
      return Theme(
        data: ThemeData.light().copyWith(
          colorScheme: ColorScheme.light(
            // change the border color
            primary: AppColors.app,
            // change the text color
            onSurface: AppColors.app,
          ),
        ),
        child: child!,
      );
    },
  );
  if (newTime == null) return;

  return timeController.text = newTime.format(context).toString();
}
