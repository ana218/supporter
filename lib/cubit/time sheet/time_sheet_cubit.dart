import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/data/time sheet/time_sheet_api.dart';
import '../../models/time sheet/generic active/generic_active_model.dart';
import '../../models/time sheet/activities details/activities_details_model.dart';
import '../../models/time sheet/manager time sheet/manager_time_sheet_model.dart';
import '../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../models/time sheet/week ranges/week_ranges_model.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/messages.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import '../../public/widgets/const/navigation.dart';
import '../../src/time sheet/add_time_sheet_screen.dart';
import 'time_sheet_state.dart';

class TimeSheetCubit extends Cubit<TimeSheetState> with RouteAwareCubit {
  TimeSheetCubit() : super(TimeSheetState());

  final TimeSheetApi timeSheetApi = TimeSheetApi();

  // ============================================
  Future<void> getWeekRanges() async {
    updateData(weekRangesStatus: RequestStatus.loading);
    final result = await timeSheetApi.getWeekRanges();
    result.when(
      error: (error) => errorState(error, isWeekRangesList: true),
      success: (model) {
        updateData(
          weekRangesStatus: RequestStatus.success,
          weekRangesList: model,
          weekRangesSelect: model.isNotEmpty ? model.first : null,
        );
        print("✅ weekRanges done");
        if (model.isNotEmpty) getTimeSheet();
      },
    );
  }

  Future<void> getTimeSheet({int? userId}) async {
    updateData(timeSheetStatus: RequestStatus.loading);
    final result = await timeSheetApi.getTimeSheet(
      employeeId: userId ?? Strings.userModel?.userId,
      startDate: formatDateOnly(state.weekRangesSelect?.weekStartDate),
      endDate: formatDateOnly(state.weekRangesSelect?.weekEndDate),
    );
    result.when(
      error: (error) => errorState(error, isTimeSheetList: true),
      success: (model) {
        updateData(
          timeSheetStatus: RequestStatus.success,
          timeSheetList: model,
        );
        print("✅ timeSheet done");
      },
    );
  }

  String formatDateOnly(String? dateTimeString) {
    final date = DateTime.parse(dateTimeString ?? '');
    return "${date.year.toString().padLeft(4, '0')}-"
        "${date.month.toString().padLeft(2, '0')}-"
        "${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> getGenericActive() async {
    updateData(genericActiveStatus: RequestStatus.loading);
    final result = await timeSheetApi.getGenericActive();
    result.when(
      error: (error) => errorState(error, isGenericActiveList: true),
      success: (model) {
        updateData(
          genericActiveStatus: RequestStatus.success,
          genericActiveList: model,
        );
        print("✅ generic active done");
      },
    );
  }

  Future<void> getActivitiesDetails() async {
    updateData(activitiesDetailsStatus: RequestStatus.loading);
    final result = await timeSheetApi.getActivitiesDetails(
      userId: Strings.userModel?.userId,
    );
    result.when(
      error: (error) => errorState(error, isActivitiesDetailsList: true),
      success: (model) {
        updateData(
          activitiesDetailsStatus: RequestStatus.success,
          activitiesDetailsList: model,
        );
        print("✅ activitiesDetails done");
      },
    );
  }

  Future<void> addTimeSheet(BuildContext context) async {
    updateData(addTimeSheetStatus: RequestStatus.loading);
    final result = await timeSheetApi.addTimeSheet(
      activityId:
          state.genericActiveSelect?.timeActivityId ??
          state.activitiesDetailsSelect?.activityId,
      activityType: state.activityType,
      dayDate: state.dayDate,
      hours: state.hours,
      comment: state.comment,
    );
    result.when(
      error: (error) => errorState(error, isAddTimeSheet: true),
      success: (model) {
        MessageToast.showSnackbar(Messages.success);
        updateData(
          addTimeSheetStatus: RequestStatus.success,
          resetAddTimeSheetData: true,
        );
        print("✅ addTimeSheet done");
        Navigator.of(context).pop();
        getTimeSheet();
      },
    );
  }

  Future<void> updateTimeSheet(BuildContext context) async {
    updateData(updateTimeSheetStatus: RequestStatus.loading);
    final result = await timeSheetApi.updateTimeSheet(
      timeSheetId: state.timeSheetSelect?.timesheetId,
      activityId:
          state.genericActiveSelect?.timeActivityId ??
          state.activitiesDetailsSelect?.activityId,
      activityType: state.activityType,
      dayDate: state.dayDate,
      hours: state.hours,
      comment: state.comment,
    );
    result.when(
      error: (error) => errorState(error, isUpdateTimeSheet: true),
      success: (model) {
        MessageToast.showSnackbar(Messages.success);
        final updateItemStatus = state.timeSheetSelect?.copyWith(
          timeActivityId:
              state.genericActiveSelect?.timeActivityId ??
              state.timeSheetSelect?.timeActivityId,
          timeActivityName:
              state.genericActiveSelect?.timeActivityName ??
              state.timeSheetSelect?.timeActivityName,
          activityId:
              state.activitiesDetailsSelect?.activityId ??
              state.timeSheetSelect?.activityId,
          activityName:
              state.activitiesDetailsSelect?.subject ??
              state.timeSheetSelect?.activityName,
          dayDate: state.dayDate ?? state.timeSheetSelect?.dayDate,
          hours: state.hours?.toInt(),
          comments: state.comment ?? state.timeSheetSelect?.comments,
        );

        final updatedList = state.timeSheetList
            .map(
              (e) => e?.timesheetId == updateItemStatus?.timesheetId
                  ? e?.copyWith(
                      timeActivityId:
                          state.genericActiveSelect?.timeActivityId ??
                          state.timeSheetSelect?.timeActivityId,
                      timeActivityName:
                          state.genericActiveSelect?.timeActivityName ??
                          state.timeSheetSelect?.timeActivityName,
                      activityId:
                          state.activitiesDetailsSelect?.activityId ??
                          state.timeSheetSelect?.activityId,
                      activityName:
                          state.activitiesDetailsSelect?.subject ??
                          state.timeSheetSelect?.activityName,
                      dayDate: state.dayDate ?? state.timeSheetSelect?.dayDate,
                      hours: state.hours?.toInt(),
                      comments:
                          state.comment ?? state.timeSheetSelect?.comments,
                    )
                  : e,
            )
            .toList();

        updateData(
          updateTimeSheetStatus: RequestStatus.success,
          timeSheetSelect: updateItemStatus,
          timeSheetList: updatedList,
          resetAddTimeSheetData: true,
        );
        print("✅ updateTimeSheet done");
        Navigator.of(context).pop();
        // getTimeSheet();
      },
    );
  }

  Future<void> submitTimeSheet(
    BuildContext context, {
    TimeSheetModel? timesheet,
  }) async {
    updateData(submitStatus: RequestStatus.loading);
    final result = await timeSheetApi.submitTimeSheet(
      weekFrom: state.weekRangesSelect?.weekStartDate,
      weekTo: state.weekRangesSelect?.weekStartDate,
      timeSheetIds: timesheet != null
          ? [timesheet.timesheetId]
          : state.timeSheetList.map((e) => e?.timesheetId).toList(),
    );
    result.when(
      error: (error) => errorState(error, isSubmit: true),
      success: (model) {
        MessageToast.showSnackbar(Messages.success);
        updateData(submitStatus: RequestStatus.success);
        print("✅ submit done");
        getTimeSheet();
      },
    );
  }

  Future<void> deleteTimeSheet(TimeSheetModel? timesheet) async {
    updateData(deleteTimeSheetStatus: RequestStatus.loading);
    final result = await timeSheetApi.deleteTimeSheet(
      timesheetId: timesheet?.timesheetId,
    );
    result.when(
      error: (error) => errorState(error, isDeleteTimeSheet: true),
      success: (model) {
        final index = state.timeSheetList.indexWhere(
          (e) => e?.timesheetId == timesheet?.timesheetId,
        );
        final updatedList = List<TimeSheetModel?>.from(state.timeSheetList);
        // حذفه من selected list
        if (index != -1) {
          updatedList.removeAt(index);
        }
        updateData(
          deleteTimeSheetStatus: RequestStatus.success,
          timeSheetList: updatedList,
        );
        MessageToast.showSnackbar(Messages.success);
        print("✅ deleteTimeSheet done");
      },
    );
  }

  // ============================================
  // manager
  Future<void> getManagerTimeSheet() async {
    updateData(managerTimeSheetStatus: RequestStatus.loading);
    final result = await timeSheetApi.getManagerTimeSheet(
      managerId: Strings.userModel?.managerId,
    );
    result.when(
      error: (error) => errorState(error, isManagerTimeSheetList: true),
      success: (model) {
        updateData(
          managerTimeSheetStatus: RequestStatus.success,
          managerTimeSheetList: model,
        );
        print("✅ managerTimeSheet done");
      },
    );
  }

  Future<void> managerUpdate(
    BuildContext context,
    String managerStatusType,
  ) async {
    updateData(updateManagerTimeSheetStatus: RequestStatus.loading);
    final result = await timeSheetApi.managerUpdate(
      requestId: state.managerTimeSheetSelect?.requestId,
      employeeId: state.managerTimeSheetSelect?.employeeId,
      statusType: managerStatusType,
      managerhuors: state.managerhuors,
      managerComment: state.managerComment,
    );
    result.when(
      error: (error) => errorState(error, isUpdateManagerTimeSheet: true),
      success: (model) {
        MessageToast.showSnackbar(Messages.success);
        updateData(
          updateManagerTimeSheetStatus: RequestStatus.success,
          resetManagerComment: true,
        );
        print("✅ updateManagerTimeSheet done");
        // Navigator.of(context).pop();
        getTimeSheet();
      },
    );
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? weekRangesStatus,
    bool resetWeekRanges = false,
    List<WeekRangesModel?>? weekRangesList,
    bool resetWeekRangesSelect = false,
    WeekRangesModel? weekRangesSelect,

    RequestStatus? timeSheetStatus,
    bool resetTimeSheet = false,
    List<TimeSheetModel?>? timeSheetList,
    bool resetTimeSheetSelect = false,
    TimeSheetModel? timeSheetSelect,

    RequestStatus? genericActiveStatus,
    bool resetGenericActive = false,
    List<GenericActiveModel?>? genericActiveList,
    bool resetGenericActiveSelect = false,
    GenericActiveModel? genericActiveSelect,

    RequestStatus? activitiesDetailsStatus,
    bool resetActivitiesDetails = false,
    List<ActivitiesDetailsModel?>? activitiesDetailsList,
    bool resetActivitiesDetailsSelect = false,
    ActivitiesDetailsModel? activitiesDetailsSelect,

    RequestStatus? addTimeSheetStatus,
    RequestStatus? updateTimeSheetStatus,
    bool resetAddTimeSheetData = false,
    int? activityType,
    String? dayDate,
    double? hours,
    String? comment,

    RequestStatus? submitStatus,
    RequestStatus? deleteTimeSheetStatus,

    RequestStatus? managerTimeSheetStatus,
    bool resetManagerTimeSheet = false,
    List<ManagerTimeSheetModel?>? managerTimeSheetList,
    bool resetManagerTimeSheetSelect = false,
    ManagerTimeSheetModel? managerTimeSheetSelect,

    RequestStatus? updateManagerTimeSheetStatus,
    bool resetManagerhuors = false,
    double? managerhuors,
    bool resetManagerComment = false,
    String? managerComment,

    bool resetFilterList = false,
    List<ManagerTimeSheetModel?>? timeSheetFilterList,
    String? empNameFilter,
    String? fromDateFilter,
    String? toDateFilter,

    String? error,
  }) {
    emit(
      state.copyWith(
        weekRangesStatus: weekRangesStatus ?? state.weekRangesStatus,
        weekRangesList: resetWeekRanges
            ? []
            : (weekRangesList ?? state.weekRangesList),
        weekRangesSelect: resetWeekRangesSelect
            ? null
            : (weekRangesSelect ?? state.weekRangesSelect),

        timeSheetStatus: timeSheetStatus ?? state.timeSheetStatus,
        timeSheetList: resetTimeSheet
            ? []
            : (timeSheetList ?? state.timeSheetList),
        timeSheetSelect: resetTimeSheetSelect
            ? null
            : (timeSheetSelect ?? state.timeSheetSelect),

        genericActiveStatus: genericActiveStatus ?? state.genericActiveStatus,
        genericActiveList: resetGenericActive
            ? []
            : (genericActiveList ?? state.genericActiveList),

        activitiesDetailsStatus:
            activitiesDetailsStatus ?? state.activitiesDetailsStatus,
        activitiesDetailsList: resetActivitiesDetails
            ? []
            : (activitiesDetailsList ?? state.activitiesDetailsList),

        addTimeSheetStatus: addTimeSheetStatus ?? state.addTimeSheetStatus,
        updateTimeSheetStatus:
            updateTimeSheetStatus ?? state.updateTimeSheetStatus,
        genericActiveSelect: resetGenericActiveSelect || resetAddTimeSheetData
            ? null
            : (genericActiveSelect ?? state.genericActiveSelect),
        activitiesDetailsSelect:
            resetActivitiesDetailsSelect || resetAddTimeSheetData
            ? null
            : (activitiesDetailsSelect ?? state.activitiesDetailsSelect),
        activityType: resetAddTimeSheetData
            ? null
            : (activityType ?? state.activityType),
        dayDate: resetAddTimeSheetData ? null : (dayDate ?? state.dayDate),
        hours: resetAddTimeSheetData ? null : (hours ?? state.hours),
        comment: resetAddTimeSheetData ? null : (comment ?? state.comment),

        submitStatus: submitStatus ?? state.submitStatus,
        deleteTimeSheetStatus:
            deleteTimeSheetStatus ?? state.deleteTimeSheetStatus,

        managerTimeSheetStatus:
            managerTimeSheetStatus ?? state.managerTimeSheetStatus,
        managerTimeSheetList: resetManagerTimeSheet
            ? []
            : (managerTimeSheetList ?? state.managerTimeSheetList),
        managerTimeSheetSelect: resetManagerTimeSheetSelect
            ? null
            : (managerTimeSheetSelect ?? state.managerTimeSheetSelect),

        updateManagerTimeSheetStatus:
            updateManagerTimeSheetStatus ?? state.updateManagerTimeSheetStatus,

        managerhuors: resetManagerhuors
            ? null
            : (managerhuors ?? state.managerhuors),
        managerComment: resetManagerComment
            ? null
            : (managerComment ?? state.managerComment),

        timeSheetFilterList: resetFilterList
            ? null
            : (timeSheetFilterList ?? state.timeSheetFilterList),
        empNameFilter: resetFilterList
            ? null
            : (empNameFilter ?? state.empNameFilter),

        fromDateFilter: resetFilterList
            ? null
            : (fromDateFilter ?? state.fromDateFilter),
        toDateFilter: resetFilterList
            ? null
            : (toDateFilter ?? state.toDateFilter),

        error: error ?? state.error,
      ),
    );
  }

  void errorState(
    String error, {
    bool isWeekRangesList = false,
    bool isTimeSheetList = false,
    bool isGenericActiveList = false,
    bool isActivitiesDetailsList = false,
    bool isAddTimeSheet = false,
    bool isUpdateTimeSheet = false,
    bool isSubmit = false,
    bool isDeleteTimeSheet = false,
    bool isManagerTimeSheetList = false,
    bool isUpdateManagerTimeSheet = false,
  }) {
    PubFun.printJson("❌ TimeSheet Error: $error");
    if (isWeekRangesList) {
      updateData(
        weekRangesStatus: RequestStatus.error,
        resetWeekRanges: true,
        resetWeekRangesSelect: true,
        error: error,
      );
    }
    if (isTimeSheetList) {
      updateData(
        timeSheetStatus: RequestStatus.error,
        resetTimeSheet: true,
        resetTimeSheetSelect: true,
        error: error,
      );
    }
    if (isGenericActiveList) {
      updateData(
        genericActiveStatus: RequestStatus.error,
        resetGenericActive: true,
        resetGenericActiveSelect: true,
        error: error,
      );
    }
    if (isActivitiesDetailsList) {
      updateData(
        activitiesDetailsStatus: RequestStatus.error,
        resetActivitiesDetails: true,
        resetActivitiesDetailsSelect: true,
        error: error,
      );
    }
    if (isAddTimeSheet) {
      updateData(
        addTimeSheetStatus: RequestStatus.error,
        resetAddTimeSheetData: true,
        error: error,
      );
    }
    if (isUpdateTimeSheet) {
      updateData(
        updateTimeSheetStatus: RequestStatus.error,
        resetAddTimeSheetData: true,
        error: error,
      );
    }
    if (isSubmit) {
      updateData(submitStatus: RequestStatus.error, error: error);
    }
    if (isDeleteTimeSheet) {
      updateData(deleteTimeSheetStatus: RequestStatus.error, error: error);
    }
    if (isManagerTimeSheetList) {
      updateData(
        managerTimeSheetStatus: RequestStatus.error,
        resetManagerTimeSheet: true,
        resetManagerTimeSheetSelect: true,
        error: error,
      );
    }

    if (isUpdateManagerTimeSheet) {
      updateData(
        updateManagerTimeSheetStatus: RequestStatus.error,
        resetManagerhuors: true,
        resetManagerComment: true,
        error: error,
      );
    }
    if (!isTimeSheetList) MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) async {
    print("✅ TimeSheet: $routeName opened");
    if (routeName == AppRoutes.addTimeSheetScreen) {
      await getGenericActive();
      await getActivitiesDetails();
    }

    if (routeName == AppRoutes.teamTimeSheetDetailsScreen) {
      updateData(resetWeekRangesSelect: true);
      getTimeSheet(userId: state.managerTimeSheetSelect?.employeeId);
    }
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ TimeSheet: $routeName closed");
    if (routeName == AppRoutes.addTimeSheetScreen) {
      updateData(resetAddTimeSheetData: true);
    }

    if (routeName == AppRoutes.teamTimeSheetDetailsScreen) {
      updateData(resetManagerTimeSheetSelect: true, resetTimeSheet: true);
    }

    if (routeName == AppRoutes.timeSheetDetailsScreen) {
      updateData(
        resetTimeSheetSelect: true,
        resetManagerhuors: true,
        resetManagerComment: true,
      );
    }
  }

  // ============================================
  void editTimeSheet(BuildContext context, TimeSheetModel? timesheet) {
    Navigation.push(
      context,
      AppRoutes.addTimeSheetScreen,
      arguments: AddTimeSheetScreen(isEdit: true),
    );
    updateData(
      timeSheetSelect: timesheet,
      genericActiveSelect: GenericActiveModel(
        timeActivityId: timesheet?.timeActivityId,
        timeActivityName: timesheet?.timeActivityName,
      ),
      activitiesDetailsSelect: ActivitiesDetailsModel(
        activityId: timesheet?.activityId,
        subject: timesheet?.activityName,
      ),
      activityType: timesheet?.timeActivityId != null ? 1 : 2,
      dayDate: timesheet?.dayDate,
      hours: timesheet?.hours?.toDouble(),
      comment: timesheet?.comments,
    );
  }

  void filterActivity() {
    final list = state.managerTimeSheetList.where((item) {
      final meetingNameMatch = state.empNameFilter == null
          ? true
          : item?.fullName?.toLowerCase().contains(
              state.empNameFilter?.toLowerCase() ?? '',
            );

      return (meetingNameMatch ?? true);
    }).toList();
    updateData(timeSheetFilterList: list);
  }

  // void selectAll(bool isSelect) {
  //   final updatedList = state.assigneeList
  //       .map((e) => e?.copyWith(isSelect: isSelect))
  //       .toList();
  //   emit(
  //     state.copyWith(assigneeList: updatedList, assigneeSelected: updatedList),
  //   );
  // }

  // void selectUser(bool isSelect, AssigneeModel? user) {
  //   final updatedList = state.assigneeList
  //       .map(
  //         (e) =>
  //             e?.userId == user?.userId ? e?.copyWith(isSelect: isSelect) : e,
  //       )
  //       .toList();
  //   updateData(
  //     assigneeList: updatedList,
  //     resetAssigneeSelected: !isSelect,
  //     assigneeSelected: updatedList,
  //   );
  // }
}
