import 'package:flutter/material.dart';

import '../../splash_screen.dart';
import '../../src/activities/activity_details_screen.dart';
import '../../src/activities/add_activity_screen.dart';
import '../../src/auth/change_password_screen.dart';
import '../../src/auth/forget_password_screen.dart';
import '../../src/auth/login_screen.dart';
import '../../src/auth/register_screen.dart';
import '../../src/nav_bar/nav_bar_screen.dart';
import '../../src/notification/notification_screen.dart';
import '../../src/review meeting/add_meeting_screen.dart';
import '../../src/time sheet/add_time_sheet_screen.dart';
import '../../src/time sheet/team_time_sheet_details_screen.dart';
import '../../src/time sheet/time_sheet_details_screen.dart';
import '../../update_version_screen.dart';

// Generic RouteBuilder
// typedef RouteBuilder<T> = Widget Function(BuildContext context, T? args);
typedef RouteBuilder = Widget Function(BuildContext context, dynamic args);

class AppRoutes {
  static const String home = "/";
  static const String updateScreen = "/UpdateVersionScreen";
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
    home: (context, args) => args ?? SplashScreen(),
    updateScreen: (context, args) => args ?? const UpdateVersionScreen(),
    login: (context, args) => args ?? const LoginScreen(),
    register: (context, args) => args ?? const RegisterScreen(),
    forgetPass: (context, args) => args ?? const ForgetPasswordScreen(),

    navBar: (context, args) => args ?? const NavBarScreen(),

    addActivityScreen: (context, args) => args ?? const AddActivityScreen(),
    activityDetailsScreen: (context, args) =>
        args ?? const ActivityDetailsScreen(),

    addMeetingScreen: (context, args) => args ?? const AddMeetingScreen(),

    addTimeSheetScreen: (context, args) => args ?? const AddTimeSheetScreen(),
    teamTimeSheetDetailsScreen: (context, args) =>
        args ?? const TeamTimeSheetDetailsScreen(),
    timeSheetDetailsScreen: (context, args) =>
        args ?? const TimeSheetDetailsScreen(),

    changePass: (context, args) => args ?? ChangePasswordScreen(),
    notification: (context, args) => args ?? NotificationScreen(),
  };
}
