import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/time sheet/generic active/generic_active_model.dart';
import '../../models/time sheet/activities details/activities_details_model.dart';
import '../../models/time sheet/manager time sheet/manager_time_sheet_model.dart';
import '../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../models/time sheet/week ranges/week_ranges_model.dart';
import '../../public/shared/enum.dart';

part 'time_sheet_state.freezed.dart';

@freezed
class TimeSheetState with _$TimeSheetState {
  const factory TimeSheetState({
    @Default(RequestStatus.initial) RequestStatus weekRangesStatus,
    @Default([]) List<WeekRangesModel?> weekRangesList,
    WeekRangesModel? weekRangesSelect,

    @Default(RequestStatus.initial) RequestStatus timeSheetStatus,
    @Default([]) List<TimeSheetModel?> timeSheetList,
    TimeSheetModel? timeSheetSelect,

    @Default(RequestStatus.initial) RequestStatus genericActiveStatus,
    @Default([]) List<GenericActiveModel?> genericActiveList,
    GenericActiveModel? genericActiveSelect,

    @Default(RequestStatus.initial) RequestStatus activitiesDetailsStatus,
    @Default([]) List<ActivitiesDetailsModel?> activitiesDetailsList,
    ActivitiesDetailsModel? activitiesDetailsSelect,

    @Default(RequestStatus.initial) RequestStatus addTimeSheetStatus,
    @Default(RequestStatus.initial) RequestStatus updateTimeSheetStatus,
    int? activityType,
    String? dayDate,
    double? hours,
    String? comment,

    @Default(RequestStatus.initial) RequestStatus submitStatus,
    @Default(RequestStatus.initial) RequestStatus deleteTimeSheetStatus,

    // ========================================
    @Default(RequestStatus.initial) RequestStatus managerTimeSheetStatus,
    @Default([]) List<ManagerTimeSheetModel?> managerTimeSheetList,
    ManagerTimeSheetModel? managerTimeSheetSelect,

    @Default(RequestStatus.initial) RequestStatus updateManagerTimeSheetStatus,
    double? managerhuors,
    String? managerComment,

    List<ManagerTimeSheetModel?>? timeSheetFilterList,
    String? empNameFilter,
    String? fromDateFilter,
    String? toDateFilter,

    // ========================================
    String? error,
  }) = _TimeSheetState;

  const TimeSheetState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension TimeSheetStateX on TimeSheetState {
  bool get weekRangesLoading => weekRangesStatus == RequestStatus.loading;
  bool get timeSheetLoading => timeSheetStatus == RequestStatus.loading;
  bool get genericActiveLoading => genericActiveStatus == RequestStatus.loading;
  bool get activitiesDetailsLoading =>
      activitiesDetailsStatus == RequestStatus.loading;

  bool get addTimeSheetLoading => addTimeSheetStatus == RequestStatus.loading;
  bool get updateTimeSheetLoading =>
      updateTimeSheetStatus == RequestStatus.loading;
  bool get submitLoading => submitStatus == RequestStatus.loading;
  bool get deleteTimeSheetLoading =>
      deleteTimeSheetStatus == RequestStatus.loading;
  bool get managerTimeSheetLoading =>
      managerTimeSheetStatus == RequestStatus.loading;
  bool get updateManagerTimeSheetLoading =>
      updateManagerTimeSheetStatus == RequestStatus.loading;

  bool get hasError => error?.isNotEmpty == true;
}
