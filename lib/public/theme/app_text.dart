import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'res/app_response.dart';

class AppText {
  //text style
  static TextStyle get whiteB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.white,
  );
  static TextStyle get whiteL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
  static TextStyle get whiteM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.white,
  );
  static TextStyle get whiteS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  // body
  static TextStyle get bodyB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.black,
  );
  static TextStyle get bodyL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );
  static TextStyle get bodyM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.black,
  );
  static TextStyle get bodyS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );

  // title
  static TextStyle get titleB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.app,
  );
  static TextStyle get titleL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.app,
  );
  static TextStyle get titleM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.app,
  );
  static TextStyle get titleS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.app,
  );

  // second color
  static TextStyle get secondB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.second,
  );
  static TextStyle get secondL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.second,
  );
  static TextStyle get secondM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.second,
  );
  static TextStyle get secondS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.second,
  );

  // third color
  static TextStyle get thirdB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.third,
  );
  static TextStyle get thirdL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.third,
  );
  static TextStyle get thirdM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.third,
  );
  static TextStyle get thirdS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.third,
  );

  // green color
  static TextStyle get greenB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.green,
  );
  static TextStyle get greenL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.green,
  );
  static TextStyle get greenM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.green,
  );
  static TextStyle get greenS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.green,
  );

  // orange color
  static TextStyle get orangeB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.orange,
  );
  static TextStyle get orangeL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.orange,
  );
  static TextStyle get orangeM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.orange,
  );
  static TextStyle get orangeS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.orange,
  );

  // red color
  static TextStyle get redB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.red,
  );
  static TextStyle get redL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.red,
  );
  static TextStyle get redM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.red,
  );
  static TextStyle get redS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.red,
  );

  // label
  static TextStyle get labelB => TextStyle(
    fontSize: AppRespons.fontSize(size: "B"),
    fontWeight: FontWeight.w800,
    color: AppColors.grey,
  );
  static TextStyle get labelL => TextStyle(
    fontSize: AppRespons.fontSize(size: "L"),
    fontWeight: FontWeight.bold,
    color: AppColors.grey,
  );
  static TextStyle get labelM => TextStyle(
    fontSize: AppRespons.fontSize(size: "M"),
    fontWeight: FontWeight.bold,
    color: AppColors.grey,
  );
  static TextStyle get labelS => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.grey,
  );

  //input Decoration Theme
  static TextStyle get errorStyle => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.red,
    decoration: TextDecoration.lineThrough,
    decorationColor: AppColors.red,
  );
  static TextStyle get labelStyleTextField => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.grey,
  );
  static TextStyle get counterStyleTextField => TextStyle(
    fontSize: AppRespons.fontSize(),
    fontWeight: FontWeight.w600,
    color: AppColors.black,
  );
}
