import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../models/user/user_model.dart';
import '../helpers/init_getit.dart';

class Strings {
  static bool setDarkMode = sharedPref.getBool(darkModePref) ?? true;
  static bool get darkMode => setDarkMode;

  static UserModel? setUserModel = sharedPref.getUserModel();
  static UserModel? get userModel => setUserModel;
  static String get appName => "TDP".tr();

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
  static String get tdp => "TDP | The delivery Platform".tr();

  static String get home => "Home".tr();
  static String get kpis => "Kpis".tr();

  static String get activities => "Activities".tr();
  static String get activityDetails => "Activity Details".tr();
  static String get activityData => "Activity Data".tr();
  static String get subject => "Subject".tr();
  static String get initiative => "Initiative".tr();
  static String get projectService => "Project/Service".tr();
  static String get dueDate => "Due Date".tr();
  static String get expectedDays => "Expected Days".tr();
  static String get description => "Description".tr();
  static String get notes => "Notes".tr();
  static String get comments => "Comments".tr();
  static String get activity => "Activity".tr();

  static String get assignedTo => "Assigned to".tr();

  static String get addActivity => "Add Activity".tr();
  static String get task => "Task".tr();
  static String get meeting => "Meeting".tr();
  static String get call => "Call".tr();
  static String get enterTaskSubject => "Enter Task Subject".tr();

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
  static String get onGoing => "On Going".tr();

  static String get qcTicket => "Qc".tr();
  static String get desTicket => "Des".tr();
  static String get reqTicket => "Req".tr();

  static String get title => "Title".tr();
  static String get component => "Component".tr();
  static String get severity => "Severity".tr();
  static String get creator => "Creator".tr();
  static String get type => "Type".tr();
  static String get completion => "Completion".tr();
  static String get requirement => "Requirement".tr();
  static String get priority => "Priority".tr();
  static String get project => "Project".tr();
  static String get skill => "Skill".tr();
  static String get status => "Status".tr();
  static String get submissionDate => "Submission Date".tr();

  static String get designTicke => "Design".tr();
  static String get name => "Name".tr();
  static String get assignee => "Assignee".tr();

  static String get requirements => "Requirements".tr();
  static String get relatedRequirements => "Related Requirements".tr();
  static String get rEQREF => "REQ.REF".tr();

  static String get reviewMeeting => "Review Meeting".tr();
  static String get addMeeting => "Add Meeting".tr();
  static String get meetinDone => "Meeting Done".tr();
  static String get meetinCancle => "Meeting Cancle".tr();
  static String get meetinName => "Meeting Name".tr();
  static String get meetingDate => "Meeting Date".tr();
  static String get meetingStatus => "Meeting Status".tr();
  static String get attend => "Attendees".tr();
  static String get addAttend => "Add Attendees".tr();
  static String get agenda => "Agenda".tr();
  static String get addAgenda => "Add Agenda".tr();
  static String get add => "Add".tr();

  static String get timeSheet => "Time Sheet".tr();
  static String get weekRanges => "Week Ranges".tr();
  static String get managerComments => "Manager Comments".tr();
  static String get approve => "Approve".tr();
  static String get returnSheet => "Return".tr();

  static String get addTimeSheet => "Add Time Sheet".tr();
  static String get timeSheetDetails => "Time Sheet Details".tr();
  static String get managerHours => "Manager Hours".tr();
  static String get hours => "Hours".tr();
  static String get hoursManager => "Hours Manager".tr();
  static String get commentManager => "comment Manager".tr();
  static String get genericActivity => "Generic Activity".tr();

  static String get profile => "Profile".tr();
  static String get contactInfo => "Contact Information".tr();
  static String get skillsCompetencies => "Skills & Competencies".tr();
  static String get assignedProject => "Assigned Project".tr();

  static String get activityPerformance => "Activity Performance".tr();
  static String get completed => "Completed".tr();
  static String get remaining => "Remaining".tr();
  static String get overallDelayRate => "Overall Delay Rate".tr();
  static String get total => "Total".tr();
  static String get completedOnTime => "On Time".tr();
  static String get completedLate => "Late".tr();

  static String get meetingDeliverables => "Meeting Deliverables".tr();

  static String get completionStatusByProject =>
      "Completion Status by Project".tr();

  static String get timeSheetCompliance => "Time Sheet Compliance".tr();
  static String get submissionRate => "Submission Rate".tr();
  static String get avgHoursLogged => "Avg Hours Logged".tr();
  static String get varianceFromStandard => "Variance From Standard".tr();

  static String get day => "Day".tr();
  static String get effortDay => "Effort Day".tr();
  static String get date => "Date".tr();
  static String get dateFrom => "Date From".tr();
  static String get dateTo => "Date To".tr();

  static String get teamMembers => "Team Members".tr();
  static String get selectAll => "Select All".tr();
  static String get delete => "Delete".tr();
  static String get edit => "Edit".tr();

  // more Screen
  static String get editProfile => "Edit Profile".tr();
  static String get createAvatar => "Create Avatar".tr();
  static String get themeMode => "Theme Mode".tr();
  static String get aboutUs => "About Us".tr();
  static String get termsCondition => "Terms Condition".tr();
  static String get contactUs => "Contact Us".tr();
  static String get changePassword => "Change Password".tr();
  static String get logout => "Logout".tr();

  // public widget
  // =======================================
  static String get chooseAttach => "Choose Attachment".tr();
  static String get attach => "Attachment".tr();

  static String get skip => "Skip".tr();
  static String get next => "Next".tr();
  static String get getStarted => "Get Started".tr();
  static String get cancel => "Cancel".tr();
  static String get notification => "Notification".tr();

  static String get searchEmpName => "Search Employee Name".tr();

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
