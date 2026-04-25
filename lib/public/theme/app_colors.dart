import 'package:flutter/material.dart';

import '../shared/strings.dart';

class AppColors {
  //app colors
  static const Color appColor = Color(0xFF137FEC);
  static const Color appColorDark = Color(0xFF137FEC);

  static const Color secondColor = Color(0xFF137FEC);
  static const Color secondColorDark = Color(0xFF137FEC);

  static const Color thirdColor = Color(0xFF6900A9);
  static const Color thirdColorDark = Color(0xFF6900A9);

  static const Color orangeColor = Colors.orange;
  static const Color orangeColorDark = Colors.orange;

  static const Color yellowColor = Colors.yellowAccent;
  static const Color yellowColorDark = Colors.yellowAccent;

  static const Color redColor = Colors.red;
  static const Color redColorDark = Colors.red;

  static const Color greenColor = Colors.green;
  static const Color greenColorDark = Colors.green;

  static const Color greenAccentColor = Color(0xFF6EE7B7);
  static const Color greenAccentColorDark = Color(0xFF6EE7B7);

  static const Color blueColor = Colors.blueAccent;
  static const Color blueColorDark = Colors.blueAccent;

  static const Color brownColor = Colors.brown;
  static const Color brownColorDark = Colors.brown;

  static const Color tealColor = Colors.teal;
  static const Color tealColorDark = Colors.teal;

  static const Color amberAccentColor = Colors.amberAccent;
  static const Color amberAccentColorDark = Colors.amberAccent;

  static const Color indigoAccentColor = Colors.indigoAccent;
  static const Color indigoAccentColorDark = Colors.indigoAccent;

  static const Color pinkColor = Colors.pink;
  static const Color pinkColorDark = Colors.pink;

  static const Color darkGreenColor = Color(0xFF1A3831);
  static const Color darkGreenColorDark = Color(0xFF1A3831);

  // ================================================

  static const Color bgColor = Color(0xFFF7FAFF);
  static const Color bgColorDark = Color(0xFF101922);
  // static const Color bgColorDark = Color(0xFF131C3F);

  static const Color blackColor = Color(0xFF142130);
  // static const Color blackColor = Color(0xFF1C2C3A);
  // static const Color blackColor = Color(0xFF20212B);
  // static const Color blackColor = Color(0xFF1D2755);
  // static const Color blackColor = Color(0xFF110074);

  static const Color whiteColor = Colors.white;
  static const Color whiteOpacityColor = Color(0x3DFFFFFF);

  static const Color greyColor = Color(0xFFDEDEDE);

  static const Color grey1Color = Color(0xFFF2F5F7);

  // ================================================

  static Color get app => Strings.darkMode == true ? appColor : appColor;

  static Color get gradientApp =>
      Strings.darkMode == true ? appColorDark : appColor;

  static Color get second =>
      Strings.darkMode == true ? secondColorDark : secondColor;

  static Color get third =>
      Strings.darkMode == true ? thirdColorDark : thirdColor;

  static Color get orange =>
      Strings.darkMode == true ? orangeColorDark : orangeColor;

  static Color get yellow =>
      Strings.darkMode == true ? yellowColorDark : yellowColor;

  static Color get red => Strings.darkMode == true ? redColorDark : redColor;

  static Color get green =>
      Strings.darkMode == true ? greenColorDark : greenColor;
  static Color get greenAccent =>
      Strings.darkMode == true ? greenAccentColorDark : greenAccentColor;

  static Color get blue => Strings.darkMode == true ? blueColorDark : blueColor;

  static Color get brown =>
      Strings.darkMode == true ? brownColorDark : brownColor;

  static Color get teal => Strings.darkMode == true ? tealColorDark : tealColor;

  static Color get amberAccent =>
      Strings.darkMode == true ? amberAccentColorDark : amberAccentColor;

  static Color get indigoAccent =>
      Strings.darkMode == true ? indigoAccentColorDark : indigoAccentColor;

  static Color get pink => Strings.darkMode == true ? pinkColorDark : pinkColor;

  static Color get darkGreen =>
      Strings.darkMode == true ? darkGreenColorDark : darkGreenColor;

  static Color get bg => Strings.darkMode == true ? bgColorDark : bgColor;

  static Color get black => Strings.darkMode == true ? whiteColor : blackColor;

  static Color get white => Strings.darkMode == true ? blackColor : whiteColor;

  static Color get whiteOpacity => whiteOpacityColor;

  static Color get grey => const Color(0xFFA2B0BF);

  static Color get grey1 => const Color(0x91E3E5E6);

  static Color get fillColorTextField =>
      Strings.darkMode == true ? blackColor : whiteColor;

  // ================================================

  static isDenseTextField(BuildContext context) =>
      Theme.of(context).inputDecorationTheme.isDense;
  static isCollapsedTextField(BuildContext context) =>
      Theme.of(context).inputDecorationTheme.isCollapsed;
  static alignLabelWithHintTextField(BuildContext context) =>
      Theme.of(context).inputDecorationTheme.alignLabelWithHint;
}
