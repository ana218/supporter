import 'package:flutter/material.dart';

import '../../splash_page.dart';
import '../../src/auth/change_password_page.dart';
import '../../src/auth/forget_password_page.dart';
import '../../src/auth/login_page.dart';
import '../../src/auth/register_page.dart';
import '../../src/nav_bar/nav_bar_page.dart';
import '../../src/notification/notification_page.dart';
import '../../update_version_page.dart';

// Generic RouteBuilder
// typedef RouteBuilder<T> = Widget Function(BuildContext context, T? args);
typedef RouteBuilder = Widget Function(BuildContext context, dynamic args);

class AppRoutes {
  static const String home = "/";
  static const String updatePage = "/UpdateVersionScreen";
  static const String login = "/LoginScreen";
  static const String register = "/RegisterScreen";
  static const String forgetPass = "/ForgetPasswordScreen";

  static const String navBar = "/NavBarScreen";

  static const String addActivityScreen = "/AddActivityScreen";
  static const String activityDetailsScreen = "/ActivityDetailsScreen";

  static const String addMeetingScreen = "/AddMeetingScreen";

  static const String addTimeSheetScreen = "/AddTimeSheetScreen";
  static const String teamTimeSheetDetailsScreen =
      "/TeamTimeSheetDetailsScreen";
  static const String timeSheetDetailsScreen = "/TimeSheetDetailsScreen";

  static const String changePass = "/ChangePasswordScreen";
  static const String notification = "/NotificationScreen";

  static final Map<String, RouteBuilder> routes = {
    home: (context, args) => args ?? SplashPage(),
    updatePage: (context, args) => args ?? const UpdateVersionPage(),
    login: (context, args) => args ?? const LoginPage(),
    register: (context, args) => args ?? const RegisterPage(),
    forgetPass: (context, args) => args ?? const ForgetPasswordPage(),

    navBar: (context, args) => args ?? const NavBarPage(),

    changePass: (context, args) => args ?? ChangePasswordPage(),
    notification: (context, args) => args ?? NotificationPage(),
  };
}
