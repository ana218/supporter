import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'activity_model.g.dart';
part 'activity_model.freezed.dart';

@freezed
class ActivityModel with _$ActivityModel {
  @JsonSerializable(explicitToJson: true)
  const factory ActivityModel({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'dueDate') String? dueDate,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'objectId') int? objectId,
    @JsonKey(name: 'objectType') String? objectType,
    @JsonKey(name: 'activityTypeId') int? activityTypeId,
    @JsonKey(name: 'assignee') int? assignee,
    @JsonKey(name: 'isDeleted') String? isDeleted,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') DateTime? createdOn,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') DateTime? modifiedOn,
    @JsonKey(name: 'creatorName') String? creatorName,
    @JsonKey(name: 'organizationName') String? organizationName,
    @JsonKey(name: 'dealName') String? dealName,
    @JsonKey(name: 'assigneeName') String? assigneeName,
    @JsonKey(name: 'personName') String? personName,
    @JsonKey(name: 'activityTypeCode') String? activityTypeCode,
    @JsonKey(name: 'meetingAgendaActivityId') int? meetingAgendaActivityId,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'initiativeType') String? initiativeType,
    @JsonKey(name: 'assigneeFullName') String? assigneeFullName,
    @JsonKey(name: 'expectedEffortDays') int? expectedEffortDays,
    @JsonKey(name: 'qcTicketId') int? qcTicketId,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'doneDate') String? doneDate,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'designId') int? designId,
    @JsonKey(name: 'componentDueDate') String? componentDueDate,
    @JsonKey(name: 'isNotifierSkill') String? isNotifierSkill,
  }) = _ActivityModel;
  factory ActivityModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityModelFromJson(json);

  factory ActivityModel.toJson(Map<String, dynamic> json) =>
      _$ActivityModelFromJson(json);
}
