import 'package:easy_localization/easy_localization.dart';

class Messages {
  // check Api errors
  static String get errorRegister =>
      "This Email Or Phone Has Been Used Before".tr();

  // api error
  static int get status200 => 200;
  static String get statusTrue => "True";
  static String get internetError => "Check Internet Connection".tr();
  static String get apiError => "API Processing Error".tr();
  static String get error201 => "Api Error".tr();
  static String get error401 => "Unauthorized".tr();
  static String get error404 => "Url Not Found".tr();
  static String get error405 => "Wrong Method".tr();
  static String get error422 => "Error".tr();
  static String get error500 => "Server Error".tr();
  static String get modelError => "Check Model Date".tr();
  static String get noDateFound => "No Date Found".tr();
  static String missingData = "Missing Data".tr();

  // userInActive
  static String get userInActive => "User In Active".tr();

  // publice
  static String get fillFields => "Please fill in all fields".tr();

  // publice errors
  static String get success => "Success".tr();
  static String get requiredFields => "Enter The Required Fields".tr();

  // Validate errors
  static String get passValidate => "must be 6 characters ".tr();
}
