import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../api/data/activity/activity_api.dart';
import '../../models/activities/activity/activity_model.dart';
import '../../models/activities/comments/comments_model.dart';
import '../../models/activities/design/design_model.dart';
import '../../models/activities/qc ticket/qc_ticket_model.dart';
import '../../models/activities/requirement/requirement_ticket_model.dart';
import '../../models/publice_model.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/messages.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import '../../public/widgets/const/navigation.dart';
import '../public/public_cubit.dart';
import 'activity_state.dart';

class ActivityCubit extends Cubit<ActivityState> with RouteAwareCubit {
  ActivityCubit(this.publicCubit) : super(ActivityState());

  final PublicCubit publicCubit;

  final ActivityApi activityApi = ActivityApi();

  // ============================================
  Future<void> getActivityList() async {
    updateData(activityStatus: RequestStatus.loading);
    final result = await activityApi.getActivityList(
      userId: Strings.userModel?.userId,
    );
    result.when(
      error: (error) => errorState(error, isActivityList: true),
      success: (model) async {
        updateData(activityStatus: RequestStatus.success, listActivity: model);
        print("✅ Activity done");
      },
    );
  }

  Future<void> getActivityDesign() async {
    updateData(activityDesignStatus: RequestStatus.loading);
    final result = await activityApi.getActivityDesign(
      designId: state.activitySelected?.designId,
    );
    result.when(
      error: (error) => errorState(error, isActivityDesign: true),
      success: (model) async {
        updateData(
          activityDesignStatus: RequestStatus.success,
          activityDesign: model,
        );
        print("✅ Activity Design done");
      },
    );
  }

  Future<void> getQcTicket() async {
    updateData(qcTicketStatus: RequestStatus.loading);
    final result = await activityApi.getQcTicket(
      qcTicketId: state.activitySelected?.qcTicketId,
    );
    result.when(
      error: (error) => errorState(error, isQcTicket: true),
      success: (model) async {
        updateData(qcTicketStatus: RequestStatus.success, qcTicket: model);
        print("✅ qcTicket done");
      },
    );
  }

  Future<void> getRequirementTicket() async {
    updateData(requirementStatus: RequestStatus.loading);
    final result = await activityApi.getRequirementTicket(
      reqId: state.activitySelected?.requirementId,
    );
    result.when(
      error: (error) => errorState(error, isRequirement: true),
      success: (model) async {
        updateData(
          requirementStatus: RequestStatus.success,
          requirement: model,
        );
        print("✅ requirement done");
      },
    );
  }

  Future<void> getActivityComments() async {
    updateData(activityCommentsStatus: RequestStatus.loading);
    final result = await activityApi.getActivityComments(
      activityId: state.activitySelected?.activityId,
    );
    result.when(
      error: (error) =>
          errorState(error, showError: false, isActivityComments: true),
      success: (model) async {
        updateData(
          activityCommentsStatus: RequestStatus.success,
          activityComments: model,
        );
        print("✅ activityComments done");
      },
    );
  }

  Future<void> addActivityComment() async {
    updateData(addActivityCommentStatus: RequestStatus.loading);
    final result = await activityApi.addActivityComment(
      id: state.activitySelected?.activityId,
      comment: state.comment,
    );
    result.when(
      error: (error) => errorState(error, isAddActivityComment: true),
      success: (model) async {
        final List<CommentsModel?> updatedComments = [
          ...state.activityComments,
          CommentsModel(comment: state.comment, createdOn: DateTime.now()),
        ]..sort((a, b) => b!.createdOn!.compareTo(a!.createdOn!));

        updateData(
          addActivityCommentStatus: RequestStatus.success,
          activityComments: updatedComments,
          resetComment: true,
        );
        print("✅ addActivityComment done");
      },
    );
  }

  Future<void> addQcComment() async {
    updateData(addCommentStatus: RequestStatus.loading);
    final result = await activityApi.addQcComment(
      ticketId:
          state.qcTicket?.qcTicketId ?? state.activitySelected?.qcTicketId,
      comment: state.comment,
    );
    result.when(
      error: (error) => errorState(error, isAddComment: true),
      success: (model) async {
        final List<CommentsModel?> updatedComments = [
          ...(state.qcTicket?.commentDTOS ?? []),
          CommentsModel(
            comment: state.comment,
            createdOn: DateTime.parse(
              DateFormat("yyyy-MM-dd'T'HH:mm:ss").format(DateTime.now()),
            ),
          ),
        ]..sort((a, b) => b!.createdOn!.compareTo(a!.createdOn!));

        final qc = state.qcTicket?.copyWith(commentDTOS: updatedComments);

        updateData(
          addCommentStatus: RequestStatus.success,
          qcTicket: qc,
          resetComment: true,
        );
        print("✅ addComment done");
      },
    );
  }

  Future<void> addActivity(BuildContext context) async {
    if (state.taskType == null ||
        state.subject == null ||
        state.dueDate == null) {
      return MessageToast.showSnackbar(Messages.requiredFields, isError: true);
    }
    updateData(addActivityStatus: RequestStatus.loading);
    final result = await activityApi.addActivity(
      taskType: state.taskType?.type,
      activityTypeCode: state.taskType?.code,
      subject: state.subject,
      assignees: publicCubit.state.assigneeSelected
          .map((e) => e?.userId)
          .toList(),
      dueDate: state.dueDate,
      expectedEffortDays: state.expectedEffortDays,
      notes: state.notes,
      status: "I",
      initiativeType: "G",
    );
    result.when(
      error: (error) => errorState(error, isAddActivity: true),
      success: (model) async {
        MessageToast.showSnackbar(Messages.success);
        updateData(
          addActivityStatus: RequestStatus.success,
          resetAddActivity: true,
        );
        print("✅ addActivity done");
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> updateStatus(BuildContext context) async {
    updateData(updateStatus: RequestStatus.loading);
    final result = await activityApi.updateStatus(
      activityId: state.activitySelected?.activityId,
      status: "D",
    );
    result.when(
      error: (error) => errorState(error, isUpdateStatus: true),
      success: (model) {
        MessageToast.showSnackbar(Messages.success);

        final updateItemStatus = state.activitySelected?.copyWith(status: 'D');

        final updatedList = state.listActivity
            .map(
              (e) => e?.activityId == updateItemStatus?.activityId
                  ? e?.copyWith(status: 'D')
                  : e,
            )
            .toList();

        updateData(
          updateStatus: RequestStatus.success,
          listActivity: updatedList,
          activitySelected: updateItemStatus,
          resetAddActivity: true,
          resetFilterActivityList: true,
        );
        print("✅ updateStatus done");
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> updateQcStatus() async {
    updateData(updateQcStatus: RequestStatus.loading);
    final result = await activityApi.updateQcStatus(
      qcTicketId:
          state.qcTicket?.qcTicketId ?? state.activitySelected?.qcTicketId,
      statusId: publicCubit.state.statusSelect?.statusId,
    );
    result.when(
      error: (error) => errorState(error, isUpdateQcStatus: true),
      success: (model) {
        MessageToast.showSnackbar(Messages.success);

        final updateItemStatus = state.qcTicket?.copyWith(
          statusName: publicCubit.state.statusSelect?.statusName,
        );
        final updatedList = state.listActivity
            .map(
              (e) => e?.qcTicketId == updateItemStatus?.qcTicketId
                  ? e?.copyWith(status: 'D')
                  : e,
            )
            .toList();

        updateData(
          updateQcStatus: RequestStatus.success,
          listActivity: updatedList,
          qcTicket: updateItemStatus,
          resetAddActivity: true,
        );
        print("✅ updateQcStatus done");
      },
    );
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? activityStatus,
    bool resetActivityList = false,
    List<ActivityModel?>? listActivity,
    bool resetFilterActivityList = false,
    List<ActivityModel?>? filterActivity,
    CompletionModel? filterCompletion,
    int? activityType,
    bool resetActivitySelected = false,
    ActivityModel? activitySelected,

    RequestStatus? activityDesignStatus,
    bool resetActivityDesign = false,
    ActivityDesignModel? activityDesign,

    RequestStatus? qcTicketStatus,
    bool resetQcTicket = false,
    QcTicketModel? qcTicket,

    RequestStatus? requirementStatus,
    bool resetRequirement = false,
    RequirementTicketModel? requirement,

    RequestStatus? activityCommentsStatus,
    bool resetActivityComments = false,
    List<CommentsModel?>? activityComments,

    RequestStatus? addActivityCommentStatus,
    RequestStatus? addCommentStatus,
    bool resetComment = false,
    String? comment,

    RequestStatus? addActivityStatus,
    bool resetAddActivity = false,
    ActivityTypeModel? taskType,
    String? subject,
    String? dueDate,
    double? expectedEffortDays,
    String? notes,

    RequestStatus? updateStatus,
    RequestStatus? updateQcStatus,

    String? error,
  }) {
    emit(
      state.copyWith(
        activityStatus: activityStatus ?? state.activityStatus,
        listActivity: resetActivityList
            ? []
            : (listActivity ?? state.listActivity),
        filterActivity: resetActivityList || resetFilterActivityList
            ? null
            : (filterActivity ?? state.filterActivity),

        filterCompletion: resetActivityList || resetFilterActivityList
            ? null
            : (filterCompletion ?? state.filterCompletion),

        activityType: resetActivitySelected
            ? null
            : (activityType ?? state.activityType),
        activitySelected: resetActivitySelected
            ? null
            : (activitySelected ?? state.activitySelected),

        activityDesignStatus:
            activityDesignStatus ?? state.activityDesignStatus,
        activityDesign: resetActivityDesign
            ? null
            : (activityDesign ?? state.activityDesign),

        qcTicketStatus: qcTicketStatus ?? state.qcTicketStatus,
        qcTicket: resetQcTicket ? null : (qcTicket ?? state.qcTicket),

        requirementStatus: requirementStatus ?? state.requirementStatus,
        requirement: resetRequirement
            ? null
            : (requirement ?? state.requirement),

        activityCommentsStatus:
            activityCommentsStatus ?? state.activityCommentsStatus,
        activityComments: resetActivityComments
            ? []
            : (activityComments ?? state.activityComments),

        addActivityCommentStatus:
            addActivityCommentStatus ?? state.addActivityCommentStatus,
        addCommentStatus: addCommentStatus ?? state.addCommentStatus,
        comment: resetComment ? null : (comment ?? state.comment),

        addActivityStatus: addActivityStatus ?? state.addActivityStatus,

        taskType: resetAddActivity || resetFilterActivityList
            ? null
            : (taskType ?? state.taskType),
        subject: resetAddActivity ? null : (subject ?? state.subject),
        dueDate: resetAddActivity ? null : (dueDate ?? state.dueDate),
        expectedEffortDays: resetAddActivity
            ? null
            : (expectedEffortDays ?? state.expectedEffortDays),
        notes: resetAddActivity ? null : (notes ?? state.notes),

        updateStatus: updateStatus ?? state.updateStatus,
        updateQcStatus: updateQcStatus ?? state.updateQcStatus,

        error: error ?? state.error,
      ),
    );
  }

  void errorState(
    String error, {
    bool showError = true,
    bool isActivityList = false,
    bool isActivityDesign = false,
    bool isQcTicket = false,
    bool isRequirement = false,
    bool isActivityComments = false,
    bool isAddActivityComment = false,
    bool isAddComment = false,
    bool isAddActivity = false,
    bool isUpdateStatus = false,
    bool isUpdateQcStatus = false,
  }) {
    PubFun.printJson("❌ Auth Error: $error");
    if (isActivityList) {
      updateData(
        activityStatus: RequestStatus.error,
        resetActivityList: true,
        error: error,
      );
    }
    if (isActivityDesign) {
      updateData(
        activityDesignStatus: RequestStatus.error,
        resetActivityDesign: true,
        error: error,
      );
    }
    if (isQcTicket) {
      updateData(
        qcTicketStatus: RequestStatus.error,
        resetQcTicket: true,
        error: error,
      );
    }
    if (isRequirement) {
      updateData(
        requirementStatus: RequestStatus.error,
        resetRequirement: true,
        error: error,
      );
    }
    if (isActivityComments) {
      updateData(
        activityCommentsStatus: RequestStatus.error,
        resetActivityComments: true,
        error: error,
      );
    }
    if (isAddActivityComment) {
      updateData(
        addActivityCommentStatus: RequestStatus.error,
        resetComment: true,
        error: error,
      );
    }
    if (isAddComment) {
      updateData(
        addCommentStatus: RequestStatus.error,
        resetComment: true,
        error: error,
      );
    }
    if (isAddActivity) {
      updateData(addActivityStatus: RequestStatus.error, error: error);
    }
    if (isUpdateStatus) {
      updateData(updateStatus: RequestStatus.error, error: error);
    }
    if (isUpdateQcStatus) {
      updateData(updateQcStatus: RequestStatus.error, error: error);
    }
    if (showError) MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) {
    print("✅ ActivityCubit: $routeName opened");
    if (routeName == AppRoutes.updateScreen) {
      updateData(activityStatus: RequestStatus.initial);
    }
    if (routeName == AppRoutes.activityDetailsScreen) {
      if (state.activityType == 1) {
        updateData(activityStatus: RequestStatus.initial);
        getActivityComments();
      }
      if (state.activityType == 2) {
        updateData(qcTicketStatus: RequestStatus.initial);
        getQcTicket();
      }
      if (state.activityType == 3) {
        updateData(activityDesignStatus: RequestStatus.initial);
        getActivityDesign();
      }
      if (state.activityType == 4) {
        updateData(requirementStatus: RequestStatus.initial);
        getRequirementTicket();
      }
    }
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ ActivityCubit: $routeName closed");
    if (routeName == AppRoutes.activityDetailsScreen) {
      updateData(
        resetActivitySelected: true,
        resetActivityDesign: true,
        resetQcTicket: true,
        resetRequirement: true,
        resetActivityComments: true,
        resetComment: true,
      );
    }
    if (routeName == AppRoutes.addActivityScreen) {
      getActivityList();
      updateData(
        resetActivitySelected: true,
        resetActivityDesign: true,
        resetQcTicket: true,
        resetComment: true,
        resetAddActivity: true,
      );
    }
  }

  // ============================================
  void onSelectedActivity(BuildContext context, int type, ActivityModel? item) {
    updateData(activityType: type, activitySelected: item);
    Navigation.push(context, AppRoutes.activityDetailsScreen);
  }

  void filterActivity() {
    final list = state.listActivity.where((item) {
      if (item == null) return false;

      final matchType =
          state.taskType == null ||
          item.activityTypeCode == state.taskType?.code;

      final matchStatus =
          state.filterCompletion == null ||
          item.status?.toLowerCase().contains(
                state.filterCompletion!.code.toLowerCase(),
              ) ==
              true;

      final matchDate = state.filterCompletion?.code == 'I'
          ? isBeforeToday(item.dueDate)
          : true;

      return matchType && matchStatus && matchDate;
    }).toList();

    updateData(filterActivity: list);
  }

  bool isBeforeToday(String? date) {
    if (date == null) return false;

    final parsed = DateTime.tryParse(date);
    if (parsed == null) return false;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final onlyDate = DateTime(parsed.year, parsed.month, parsed.day);

    return onlyDate.isBefore(today);
  }
}
