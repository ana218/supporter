import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import '../../routes/routes.dart';

class Navigation {
  static void push(
    BuildContext context,
    String route, {
    dynamic arguments,
    Widget? currentPage,
    int? duration,
    int? backDuration,
    Alignment? alignment,
    PageTransitionType? type,
    Curve? curve,
  }) {
    Navigator.push(
      context,
      PageTransition(
        // settings: RouteSettings(name: route),
        settings: RouteSettings(name: route, arguments: arguments),
        child: AppRoutes.routes[route]!(context, arguments), // ✅ نفس الشيء هنا
        childCurrent: currentPage,
        duration: Duration(milliseconds: duration ?? 500),
        reverseDuration: Duration(
          milliseconds: backDuration ?? duration ?? 300,
        ),
        alignment: alignment ?? Alignment.bottomLeft,
        curve: curve ?? Curves.easeInOutExpo,
        type:
            EasyLocalization.of(context)!.currentLocale!.languageCode ==
                const Locale('en').languageCode
            ? type ?? PageTransitionType.fade
            : type ?? PageTransitionType.fade,
      ),
    );
  }

  static void pushNamed(
    BuildContext context,
    String route, {
    dynamic arguments,
    Widget? currentPage,
    int? duration,
    int? backDuration,
    Alignment? alignment,
    PageTransitionType? type,
    Curve? curve,
  }) {
    Navigator.pushAndRemoveUntil(
      context,
      PageTransition(
        // settings: RouteSettings(name: route),
        settings: RouteSettings(name: route, arguments: arguments),
        child: AppRoutes.routes[route]!(context, arguments), // ✅ نفس الشيء هنا
        childCurrent: currentPage,
        duration: Duration(milliseconds: duration ?? 500),
        reverseDuration: Duration(
          milliseconds: backDuration ?? duration ?? 300,
        ),
        alignment: alignment ?? Alignment.bottomLeft,
        curve: curve ?? Curves.easeInOutExpo,
        type:
            EasyLocalization.of(context)!.currentLocale!.languageCode ==
                const Locale('en').languageCode
            ? type ?? PageTransitionType.fade
            : type ?? PageTransitionType.fade,
      ),
      (Route<dynamic> route) => false,
    );
  }
}
