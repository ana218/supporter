import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../theme.dart';

class AppRespons {
  static double fontSize({String? size}) {
    if (kIsWeb) {
      return size == "B"
          ? 25
          : size == "L"
          ? 22
          : size == "M"
          ? 20
          : 18;
    } else if (Device.get().isTablet) {
      return size == "B"
          ? 20
          : size == "L"
          ? 18
          : size == "M"
          ? 16
          : 14;
    } else {
      return size == "B"
          ? 18
          : size == "L"
          ? 17
          : size == "M"
          ? 14
          : 13;
    }
  }

  static SliverGridDelegateWithMaxCrossAxisExtent gridViewWithMax({
    double mainAxisSpacing = space15,
    double crossAxisSpacing = space15,
    double maxCrossAxisExtent = 200,
    double childAspectRatio = 1.5,
  }) {
    if (kIsWeb) {
      return SliverGridDelegateWithMaxCrossAxisExtent(
        mainAxisSpacing: mainAxisSpacing,
        crossAxisSpacing: crossAxisSpacing,
        maxCrossAxisExtent: maxCrossAxisExtent,
        childAspectRatio: childAspectRatio,
      );
    } else {
      return Device.get().isTablet
          ? SliverGridDelegateWithMaxCrossAxisExtent(
              mainAxisSpacing: mainAxisSpacing,
              crossAxisSpacing: crossAxisSpacing,
              maxCrossAxisExtent: maxCrossAxisExtent,
              childAspectRatio: childAspectRatio,
            )
          : SliverGridDelegateWithMaxCrossAxisExtent(
              mainAxisSpacing: mainAxisSpacing,
              crossAxisSpacing: crossAxisSpacing,
              maxCrossAxisExtent: maxCrossAxisExtent,
              childAspectRatio: childAspectRatio,
            );
    }
  }

  static SliverGridDelegateWithFixedCrossAxisCount gridViewWithFixed({
    double mainAxisSpacing = space15,
    double crossAxisSpacing = space15,
    int rowItemCount = 2,
    double childAspectRatio = 1.5,
  }) {
    if (kIsWeb) {
      return SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: rowItemCount,
        mainAxisSpacing: mainAxisSpacing,
        crossAxisSpacing: crossAxisSpacing,
        childAspectRatio: childAspectRatio,
      );
    } else {
      return Device.get().isTablet
          ? SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: rowItemCount,
              mainAxisSpacing: mainAxisSpacing,
              crossAxisSpacing: crossAxisSpacing,
              childAspectRatio: childAspectRatio,
            )
          : SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: rowItemCount,
              mainAxisSpacing: mainAxisSpacing,
              crossAxisSpacing: crossAxisSpacing,
              childAspectRatio: childAspectRatio,
            );
    }
  }
}
