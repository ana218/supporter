class ApiString {
  //clint
  static const String baseURL = "http://65.109.83.174:8005/tdp";

  static const String apiBaseURL = baseURL;

  // auth
  static const String login = "/auth/login";

  // activities
  static const String getActivityList = "/activities/get-activities";
  static const String getActivityDesign = "/activities/get-design-details";
  static const String getQcTicket = "/qc/qc-details";
  static const String getRequirementTicket =
      "/activities/get-requirement-details";
  static const String addActivityComment = "/activities/add-comment";
  static const String getActivityComments = "/activities/comments";
  static const String addQcComment = "/qc/add-comment";
  static const String addActivity = "/activities/add-activity";
  static const String updateStatus = "/activities/update-status";
  static const String updateQCStatus = "/qc/update-status";

  // time sheet
  static const String weekRanges = "/time-sheet/get-week-ranges";
  static const String timeSheet = "/time-sheet/get-time-sheet";
  static const String genericActive = "/time-sheet/generic-active";
  static const String activitiesDetails = "/time-sheet/get-activities-details";
  static const String addTimeSheet = "/time-sheet/add-time-sheet";
  static const String updateTimeSheet = "/time-sheet/update-time-sheet";
  static const String deleteTimeSheet = "/time-sheet/delete-time-sheet";
  static const String submitTimeSheet = "/time-sheet/submit";
  static const String managerTimeSheet = "/time-sheet/manager-time-sheet";
  static const String managerUpdate = "time-sheet/status";

  // review meeting
  static const String meetings = "/meeting/review-meetings";
  static const String initiativesByUser = "/meeting/initiatives-by-user";
  static const String projectsByInitiative = "/meeting/projects-by-initiative";
  static const String attendUsers = "/meeting/attendance-users";
  static const String agenda = "/meeting/agenda";
  static const String addMeeting = "/meeting/add-meeting";
  static const String updateMeeting = "/meeting/update-meeting";
  static const String deleteMeeting = "/meeting/delete-meeting";

  // profile
  static const String skills = "/emp/user-skills";
  static const String projects = "/emp/assigned-projects";

  // public
  static const String assignees = "/activities/get-assignees-list";
  static const String status = "/qc/status";

  // kpis
  static const String activityKpis = "/dashboard/activity-performance";
  static const String meetingKpis = "/dashboard/meeting-performance";
  static const String timeSheetKpis = "/dashboard/time-sheet";

  // address
  static const String notifications = "/notifications";
}
