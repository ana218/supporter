import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/activities/activity/activity_model.dart';
import '../../models/activities/comments/comments_model.dart';
import '../../models/activities/design/design_model.dart';
import '../../models/activities/qc ticket/qc_ticket_model.dart';
import '../../models/activities/requirement/requirement_ticket_model.dart';
import '../../models/publice_model.dart';
import '../../public/shared/enum.dart';

part 'activity_state.freezed.dart';

@freezed
class ActivityState with _$ActivityState {
  const factory ActivityState({
    @Default(RequestStatus.initial) RequestStatus activityStatus,
    @Default(RequestStatus.initial) RequestStatus activityDesignStatus,
    @Default(RequestStatus.initial) RequestStatus qcTicketStatus,
    @Default(RequestStatus.initial) RequestStatus requirementStatus,
    @Default(RequestStatus.initial) RequestStatus activityCommentsStatus,
    @Default(RequestStatus.initial) RequestStatus addActivityCommentStatus,
    @Default(RequestStatus.initial) RequestStatus addCommentStatus,
    @Default(RequestStatus.initial) RequestStatus addActivityStatus,
    @Default(RequestStatus.initial) RequestStatus updateStatus,
    @Default(RequestStatus.initial) RequestStatus updateQcStatus,

    // ========================================
    // 🔹 بيانات النماذج
    @Default([]) List<ActivityModel?> listActivity,
    List<ActivityModel?>? filterActivity,
    CompletionModel? filterCompletion,
    int? activityType,
    ActivityModel? activitySelected,
    @Default([]) List<CommentsModel?> activityComments,

    ActivityDesignModel? activityDesign,
    QcTicketModel? qcTicket,
    RequirementTicketModel? requirement,

    String? comment,

    ActivityTypeModel? taskType,
    String? subject,
    String? dueDate,
    double? expectedEffortDays,
    String? notes,

    String? error,
  }) = _ActivityState;

  const ActivityState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension ActivityStateX on ActivityState {
  bool get activityLoading => activityStatus == RequestStatus.loading;
  bool get activityDesignLoading =>
      activityDesignStatus == RequestStatus.loading;
  bool get qcTicketLoading => qcTicketStatus == RequestStatus.loading;
  bool get requirementLoading => requirementStatus == RequestStatus.loading;
  bool get activityCommentsLoading =>
      activityCommentsStatus == RequestStatus.loading;
  bool get addActivityCommentLoading =>
      addActivityCommentStatus == RequestStatus.loading;
  bool get addCommentLoading => addCommentStatus == RequestStatus.loading;
  bool get addActivityLoading => addActivityStatus == RequestStatus.loading;
  bool get updateLoading => updateStatus == RequestStatus.loading;
  bool get updateQcLoading => updateQcStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
