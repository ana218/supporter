import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/data/kpis/kpis_api.dart';
import '../../models/kpis/activity meeting kpi/activity_meeting_kpi_model.dart';
import '../../models/kpis/time sheet kpi/time_sheet_kpi_model.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import 'kpis_state.dart';

class KpisCubit extends Cubit<KpisState> with RouteAwareCubit {
  KpisCubit() : super(KpisState());

  final KpisApi kpisApi = KpisApi();

  // ============================================
  Future<void> getActivityKpis() async {
    updateData(activityKpisStatus: RequestStatus.loading);
    final result = await kpisApi.getActivityKpis(
      userId: Strings.userModel?.userId,
      month: state.month ?? DateTime.now().month,
      year: state.year ?? DateTime.now().year,
    );
    result.when(
      error: (error) => errorState(error, isActivityKpis: true),
      success: (model) async {
        updateData(
          activityKpisStatus: RequestStatus.success,
          activityKpis: model,
        );
        print("✅ ActivityKpis done");
      },
    );
  }

  Future<void> getMeetingKpis() async {
    updateData(meetingKpisStatus: RequestStatus.loading);
    final result = await kpisApi.getMeetingKpis(
      userId: Strings.userModel?.userId,
      month: state.month ?? DateTime.now().month,
      year: state.year ?? DateTime.now().year,
    );
    result.when(
      error: (error) => errorState(error, isMeetingKpis: true),
      success: (model) async {
        updateData(
          meetingKpisStatus: RequestStatus.success,
          meetingKpis: model,
        );
        print("✅ MeetingKpis done");
      },
    );
  }

  Future<void> getTimeSheetKpis() async {
    updateData(timeSheetKpisStatus: RequestStatus.loading);
    final result = await kpisApi.getTimeSheetKpis(
      userId: Strings.userModel?.userId,
      month: state.month ?? DateTime.now().month,
      year: state.year ?? DateTime.now().year,
    );
    result.when(
      error: (error) => errorState(error, isTimeSheetKpis: true),
      success: (model) async {
        updateData(
          timeSheetKpisStatus: RequestStatus.success,
          timeSheetKpis: model,
        );
        print("✅ TimeSheetKpis done");
      },
    );
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? activityKpisStatus,
    bool resetActivityKpis = false,
    ActivityMeetingKpiModel? activityKpis,

    RequestStatus? meetingKpisStatus,
    bool resetMeetingKpis = false,
    ActivityMeetingKpiModel? meetingKpis,

    RequestStatus? timeSheetKpisStatus,
    bool resetTimeSheetKpis = false,
    TimeSheetKpiModel? timeSheetKpis,

    bool resetDate = false,
    int? month,
    int? year,

    String? error,
  }) {
    emit(
      state.copyWith(
        activityKpisStatus: activityKpisStatus ?? state.activityKpisStatus,
        activityKpis: resetActivityKpis
            ? null
            : (activityKpis ?? state.activityKpis),

        meetingKpisStatus: meetingKpisStatus ?? state.meetingKpisStatus,
        meetingKpis: resetMeetingKpis
            ? null
            : (meetingKpis ?? state.meetingKpis),

        timeSheetKpisStatus: timeSheetKpisStatus ?? state.timeSheetKpisStatus,
        timeSheetKpis: resetTimeSheetKpis
            ? null
            : (timeSheetKpis ?? state.timeSheetKpis),

        month: resetDate ? null : (month ?? state.month),
        year: resetDate ? null : (year ?? state.year),

        error: error ?? state.error,
      ),
    );
  }

  void errorState(
    String error, {
    bool isActivityKpis = false,
    bool isMeetingKpis = false,
    bool isTimeSheetKpis = false,
  }) {
    PubFun.printJson("❌ Auth Error: $error");
    if (isActivityKpis) {
      updateData(
        activityKpisStatus: RequestStatus.error,
        resetActivityKpis: true,
        error: error,
      );
    }
    if (isMeetingKpis) {
      updateData(
        meetingKpisStatus: RequestStatus.error,
        resetMeetingKpis: true,
        error: error,
      );
    }
    if (isTimeSheetKpis) {
      updateData(
        timeSheetKpisStatus: RequestStatus.error,
        resetTimeSheetKpis: true,
        error: error,
      );
    }

    MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) {
    print("✅ Public: $routeName opened");
    // if (routeName == AppRoutes.addActivityScreen) {
    //   getAssignee();
    // }
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ Public: $routeName closed");
    // if (routeName == AppRoutes.addActivityScreen) {
    //   updateData(resetAssigneeSelected: true);
    // }
  }

  // ============================================
  void onRefresh() {
    getActivityKpis();
    getMeetingKpis();
    getTimeSheetKpis();
  }
}
