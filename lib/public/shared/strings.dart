import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../models/user/user_model.dart';
import '../helpers/init_getit.dart';

class Strings {
  static bool setDarkMode = sharedPref.getBool(darkModePref) ?? false;
  static bool get darkMode => setDarkMode;

  static UserModel? setUserModel = sharedPref.getUserModel();
  static UserModel? get userModel => setUserModel;
  static String get appName => "Supporter".tr();

  // =======================================
  // Auth
  static String get appBarHi => "Hi".tr();
  static String get appBarHiD => "I Hope You Have A Good Day.".tr();
  static String get userName => "User Name".tr();
  static String get email => "Email".tr();
  static String get phone => "Phone".tr();
  static String get password => "Password".tr();
  static String get confirmPass => "Confirm Password".tr();
  static String get newPassword => "New Password".tr();
  static String get rememberMe => "Remember Me".tr();
  static String get forgotPass => "Forgot Password".tr();
  static String get logIn => "LogIn".tr();
  static String get register => "Register".tr();
  static String get or => "OR".tr();
  static String get haveAccount => "I Have An Account?".tr();
  static String get newAccount => "I Don't Have An Account?".tr();
  static String get createAccount => "Create Account".tr();

  static String get activity => "Activity".tr();
  static String get news => "News".tr();

  // vibes
  static String get vibes => "Vibes".tr();

  // Financial
  static String get financial => "Financial".tr();
  static String get financialDetails => "Financial Details";
  static String get addFinancial => "Add Financial";
  static String get financialName => "Financial Name";
  static String get financialNameHint => "e.g. Car Loan, Mortgage…";
  static String get totalAmount => "Total Amount";
  static String get amountPaid => "Amount Paid";
  static String get instalmentAmount => "Instalment Amount";
  static String get remaining => "Remaining";
  static String get startDate => "Start Date";
  static String get endDate => "End Date";
  static String get periodicity => "Periodicity";
  static String get count => "Count";
  static String get alartDaysBeforePayment => "Alart Days Before Payment";
  static String get nextPayment => "Next Payment";
  static String get installments => "Installments";
  static String get paid => "Paid";
  static String get notPaid => "Not Paid";
  static String get due => "Due";

  static String get docDetails => "Docs Details".tr();
  static String get docs => "Docs".tr();
  static String get addDoc => "Add Docs".tr();
  static String get add => "+ Add".tr();
  static String get all => "All".tr();
  static String get expired => "Expired".tr();
  static String get expiring => "Expiring".tr();
  static String get valid => "Valid".tr();
  static String get expires => "Expires: ".tr();
  static String get expiringSoon => "Expiring Soon".tr();

  static String get renewalGuideTitle => "RENEWAL GUIDE".tr();
  static String get guideStep1 =>
      "Gather required documents (birth cert, national ID)".tr();
  static String get guideStep2 =>
      "Visit passport office or apply online at egovt.eg".tr();
  static String get guideStep3 => "Pay EGP 450 fee + EGP 50 processing".tr();
  static String get guideStep4 => "Processing time: 5-10 working days".tr();
  static String get guideStep5 =>
      "Express service available for EGP 200 extra".tr();
  static String get openOfficialPortal => "Open Official Portal".tr();

  // doc details
  static String get docAlertMessage =>
      "This passport expires in 3 days! Renew immediately to avoid travel restrictions."
          .tr();
  static String get docTitlePlaceholder => "Sherif — Passport".tr();
  static String get docSubtitlePlaceholder => "Passport · Egypt".tr();
  static String get docNumberTitle => "Document Number".tr();
  static String get docNumberValue => "A12345678".tr();
  static String get issuingCountryTitle => "Issuing Country".tr();
  static String get issuingCountryValue => "Egypt".tr();
  static String get issuingAuthorityTitle => "Issuing Authority".tr();
  static String get issuingAuthorityValue => "Ministry of Interior".tr();
  static String get issueDateTitle => "Issue Date".tr();
  static String get issueDateValue => "2020-03-15".tr();
  static String get expiryDateTitle => "Expiry Date".tr();
  static String get expiryDateValue => "2026-03-15".tr();
  static String get renewalCostTitle => "Renewal Cost".tr();
  static String get renewalCostValue => "EGP 450".tr();
  static String get tagsTitle => "Tags".tr();
  static String get tagsValue => "travel, sherif".tr();

  // add doc
  static String get scanOrUpload => "Scan or Upload Document".tr();
  static String get scanOptions => "Camera · File Picker · Drive".tr();
  static String get docLabel => "DOCUMENT LABEL *".tr();
  static String get docLabelHint => "e.g. Sherif — Passport".tr();
  static String get docType => "DOCUMENT TYPE *".tr();
  static String get docTypeHint => "Passport".tr();
  static String get docNumber => "DOCUMENT NUMBER".tr();
  static String get docNumberHint => "As shown on document".tr();
  static String get issuingCountry => "ISSUING COUNTRY".tr();
  static String get issuingCountryHint => "Egypt".tr();
  static String get issuingAuthority => "ISSUING AUTHORITY".tr();
  static String get issuingAuthorityHint => "e.g. Ministry of Interior".tr();
  static String get issueDate => "ISSUE DATE".tr();
  static String get issueDateHint => "mm/dd/yyyy".tr();
  static String get expiryDate => "EXPIRY DATE".tr();
  static String get expiryDateHint => "mm/dd/yyyy".tr();
  static String get renewalCost => "RENEWAL COST".tr();
  static String get renewalCostHint => "0.00".tr();
  static String get currencyLabel => "CURRENCY".tr();
  static String get storageMode => "STORAGE MODE".tr();
  static String get cloudOnlyDefault => "☁ Cloud Only (Default)".tr();
  static String get tags => "TAGS (COMMA-SEPARATED)".tr();
  static String get tagsHint => "e.g. travel, sherif".tr();
  static String get description => "Description".tr();
  static String get uploadFile => "Upload File".tr();

  // more Screen
  static String get profile => "Profile".tr();

  static String get accountTitle => "Account Title".tr();
  static String get profileSettings => "Profile Settings".tr();
  static String get securityBiometrics => "Security Biometrics".tr();

  static String get dangerZoneTitle => "Danger Zone Title".tr();
  static String get dataTitle => "Data Title".tr();

  static String get preferences => "Preferences".tr();
  static String get security => "Security".tr();

  static String get editProfile => "Edit Profile".tr();
  static String get createAvatar => "Create Avatar".tr();
  static String get themeMode => "Theme Mode".tr();
  static String get about => "About Us".tr();
  static String get terms => "Terms Condition".tr();
  static String get contactUs => "Contact Us".tr();
  static String get changePassword => "Change Password".tr();
  static String get logout => "Logout".tr();
  static String get appVersion => "App Version".tr();

  // status
  static String get delayed => "Delayed".tr();
  static String get inProgress => "In Progress".tr();
  static String get pending => "Pending".tr();
  static String get done => "Done".tr();
  static String get notDone => "NotDone".tr();
  static String get lateActivity => "Late".tr();
  static String get close => "Close".tr();
  static String get returnStatus => "Return".tr();
  static String get canceled => "Canceled".tr();
  static String get finished => "Finished".tr();

  // public widget
  // =======================================
  static String get title => "Title".tr();
  static String get notes => "Notes".tr();
  static String get comments => "Comments".tr();

  static String get day => "Day".tr();
  static String get effortDay => "Effort Day".tr();
  static String get date => "Date".tr();
  static String get dateFrom => "Date From".tr();
  static String get dateTo => "Date To".tr();

  static String get selectAll => "Select All".tr();
  static String get delete => "Delete".tr();
  static String get edit => "Edit".tr();

  static String get skip => "Skip".tr();
  static String get next => "Next".tr();
  static String get getStarted => "Get Started".tr();
  static String get cancel => "Cancel".tr();
  static String get notification => "Notification".tr();

  static String get chooseAttach => "Choose Attachment".tr();
  static String get attach => "Attachment".tr();

  static String get deleteAccount => "Delete Account".tr();
  static String get deleteAccountMessage => "Delete Account Message".tr();
  static String get sureDeleteAccount => "Sure Delete Account".tr();
  static String get save => "Save".tr();
  static String get search => "Search".tr();
  static String get reset => "Reset".tr();
  static String get filter => "Filter".tr();
  static String get ok => "Ok".tr();
  static String get submit => "Submit".tr();
  static String get submitAll => "Submit All".tr();
  static String get send => "Send".tr();

  // Languge
  // =======================================
  static GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static String get language => "Language".tr();
  static String get arabic => "Arabic".tr();
  static String get english => "English".tr();

  static String get ar => 'ar';
  static String get en => 'en';
  static String currentLocale =
      EasyLocalization.of(navigatorKey.currentContext!)?.locale.languageCode ??
      en;
  static String setLang = currentLocale == en ? en : ar;
  static String get getCurrentLang => setLang;

  // ==========================
  // app publice String
  static String get currency => "EGP";
  static String get dateFormat => 'timeAgo';

  // Shared Preferences Keys Start
  static String get onBoarding => 'on_boarding';
  static String get darkModePref => 'dark_mode';
  static String get cachingUserModel => 'user_data';
  static String get notificationModel => 'notification_model';

  // validate
  // =======================================
  static const String regexEmailPattern =
      r"[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?";
  static const String regexUrlPattern =
      r'(http|https)://[\w-]+(\.[\w-]+)+([\w.,@?^=%&amp;:/~+#-]*[\w@?^=%&amp;/~+#-])?';
  static const int _uploadLimitMegaByteToByteLimit = 10;
  static const int appVideoUploadSizeByteLimit =
      _uploadLimitMegaByteToByteLimit * 1024 * 1024;
  static const String appVideoUploadSizeLimitString = "10 Mb";
  static const int appImageUploadSizeByteLimit =
      _uploadLimitMegaByteToByteLimit * 1024 * 1024;
  static const String appImageUploadSizeLimitString = "10 Mb";
  static const int appPdfUploadSizeByteLimit =
      _uploadLimitMegaByteToByteLimit * 1024 * 1024;
  static const String appPdfUploadSizeLimitString = "10 Mb";
}
