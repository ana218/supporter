import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text.dart';

const double space20 = 20;
const double space15 = 15;
const double space10 = 10;
const double space5 = 5;

ThemeData lightTheme = ThemeData(
  fontFamily: 'Dubai',
  brightness: Brightness.light,
  scaffoldBackgroundColor: AppColors.bgColor,
  unselectedWidgetColor: AppColors.white,
  primaryColor: AppColors.appColor,
  indicatorColor: AppColors.secondColor,
  cardColor: AppColors.whiteColor,
  hintColor: AppColors.secondColor,
  disabledColor: AppColors.greyColor,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.whiteColor,
    selectedItemColor: AppColors.secondColor,
    unselectedItemColor: AppColors.greyColor,
    type: BottomNavigationBarType.fixed,
    showUnselectedLabels: false,
  ),
  inputDecorationTheme: InputDecorationTheme(
    isDense: true,
    fillColor: AppColors.whiteColor,
    isCollapsed: true,
    alignLabelWithHint: true,
    contentPadding: const EdgeInsets.all(space20),
    counterStyle: AppText.counterStyleTextField,
    labelStyle: AppText.labelStyleTextField,
    errorStyle: AppText.errorStyle,
  ),
  textTheme: TextTheme(
    displayLarge: AppText.whiteL,
    displayMedium: AppText.whiteM,
    displaySmall: AppText.whiteS,

    //
    bodyLarge: AppText.bodyL,
    bodyMedium: AppText.bodyM,
    bodySmall: AppText.bodyS,
    //
    titleLarge: AppText.titleL,
    titleMedium: AppText.titleM,
    titleSmall: AppText.titleS,
    //
    headlineLarge: AppText.secondL,
    headlineMedium: AppText.secondM,
    headlineSmall: AppText.secondS,
    //
    labelLarge: AppText.labelL,
    labelMedium: AppText.labelM,
    labelSmall: AppText.labelS,
  ),
);

ThemeData darkTheme = ThemeData(
  fontFamily: 'Dubai',
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.bgColorDark,
  unselectedWidgetColor: AppColors.blackColor,
  primaryColor: AppColors.appColorDark,
  indicatorColor: AppColors.secondColorDark,
  cardColor: AppColors.blackColor,
  hintColor: AppColors.secondColorDark,
  disabledColor: AppColors.greyColor,
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: AppColors.blackColor,
    selectedItemColor: AppColors.secondColorDark,
    unselectedItemColor: AppColors.greyColor,
    type: BottomNavigationBarType.fixed,
    showUnselectedLabels: false,
  ),
  inputDecorationTheme: InputDecorationTheme(
    isDense: true,
    fillColor: AppColors.blackColor,
    isCollapsed: true,
    alignLabelWithHint: true,
    contentPadding: const EdgeInsets.all(space20),
    counterStyle: AppText.counterStyleTextField,
    labelStyle: AppText.labelStyleTextField,
    errorStyle: AppText.errorStyle,
  ),
  textTheme: TextTheme(
    displayLarge: AppText.whiteL,
    displayMedium: AppText.whiteM,
    displaySmall: AppText.whiteS,
    //
    bodyLarge: AppText.bodyL,
    bodyMedium: AppText.bodyM,
    bodySmall: AppText.bodyS,
    //
    titleLarge: AppText.titleL,
    titleMedium: AppText.titleM,
    titleSmall: AppText.titleS,
    //
    headlineLarge: AppText.secondL,
    headlineMedium: AppText.secondM,
    headlineSmall: AppText.secondS,
    //
    labelLarge: AppText.labelL,
    labelMedium: AppText.labelM,
    labelSmall: AppText.labelS,
  ),
);
