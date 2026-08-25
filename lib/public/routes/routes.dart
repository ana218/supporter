import 'package:flutter/material.dart';

import '../../splash_page.dart';
import '../../src/activity/activity_details_page.dart';
import '../../src/activity/add_activity_page.dart';
import '../../src/auth/change_password_page.dart';
import '../../src/auth/forget_password_page.dart';
import '../../src/auth/login_page.dart';
import '../../src/auth/register_page.dart';
import '../../src/docs/add/add_doc_page.dart';
import '../../src/docs/details/doc_details_page.dart';
import '../../src/financial/add/add_financial_page.dart';
import '../../src/financial/financial_details_page.dart';
import '../../src/nav_bar/nav_bar_page.dart';
import '../../src/notification/notification_page.dart';
import '../../src/onboarding/on_Boarding_page.dart';
import '../../update_version_page.dart';

// Generic RouteBuilder
// typedef RouteBuilder<T> = Widget Function(BuildContext context, T? args);
typedef RouteBuilder = Widget Function(BuildContext context, dynamic args);

class AppRoutes {
  static const String home = "/";
  static const String onBoarding = "/OnBoardingPage";
  static const String updatePage = "/UpdateVersionPage";
  static const String login = "/LoginPage";
  static const String register = "/RegisterPage";
  static const String forgetPass = "/ForgetPasswordPage";

  static const String navBar = "/NavBarPage";

  static const String addActivity = "/AddActivityPage";
  static const String activityDetails = "/ActivityDetailsPage";

  static const String addDoc = "/AddDocPage";
  static const String docDetails = "/DocDetailsPage";

  static const String financialDetails = "/financialDetails";
  static const String addFinancial = "/add-financial";

  static const String changePass = "/ChangePasswordPage";
  static const String notification = "/NotificationPage";

  static final Map<String, RouteBuilder> routes = {
    home: (context, args) => args ?? SplashPage(),
    onBoarding: (context, args) => args ?? const OnBoardingPage(),
    updatePage: (context, args) => args ?? const UpdateVersionPage(),
    login: (context, args) => args ?? const LoginPage(),
    register: (context, args) => args ?? const RegisterPage(),
    forgetPass: (context, args) => args ?? const ForgetPasswordPage(),

    navBar: (context, args) => args ?? const NavBarPage(),

    addActivity: (context, args) => args ?? const AddActivityPage(),
    activityDetails: (context, args) => args ?? ActivityDetailsPage(item: args),

    addDoc: (context, args) => args ?? const AddDocPage(),
    docDetails: (context, args) => args ?? const DocDetailsPage(),

    financialDetails: (context, args) => FinancialDetailsPage(item: args),
    addFinancial: (context, args) => const AddFinancialPage(),

    changePass: (context, args) => args ?? ChangePasswordPage(),
    notification: (context, args) => args ?? NotificationPage(),
  };
}
