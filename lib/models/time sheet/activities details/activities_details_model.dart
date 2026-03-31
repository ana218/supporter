import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'activities_details_model.g.dart';
part 'activities_details_model.freezed.dart';

@freezed
class ActivitiesDetailsModel with _$ActivitiesDetailsModel {
  @JsonSerializable(explicitToJson: true)
  const factory ActivitiesDetailsModel({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'dueDate') DateTime? dueDate,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'objectId') int? objectId,
    @JsonKey(name: 'objectType') String? objectType,
    @JsonKey(name: 'activityTypeId') int? activityTypeId,
    @JsonKey(name: 'assignee') String? assignee,
    @JsonKey(name: 'creatorName') String? creatorName,
    @JsonKey(name: 'assigneeName') String? assigneeName,
    @JsonKey(name: 'asigneeFullName') String? asigneeFullName,
    @JsonKey(name: 'organizationName') String? organizationName,
    @JsonKey(name: 'dealName') String? dealName,
    @JsonKey(name: 'personName') String? personName,
    @JsonKey(name: 'activityTypeCode') String? activityTypeCode,
    @JsonKey(name: 'meetingAgendaActivityId') int? meetingAgendaActivityId,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'initiativeType') String? initiativeType,
    @JsonKey(name: 'expectedEffortDays') String? expectedEffortDays,
    @JsonKey(name: 'qcTicketId') int? qcTicketId,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'doneDate') String? doneDate,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'designId') int? designId,
    @JsonKey(name: 'componentDueDate') String? componentDueDate,
    @JsonKey(name: 'isNotifierSkill') String? isNotifierSkill,
  }) = _ActivitiesDetailsModel;
  factory ActivitiesDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$ActivitiesDetailsModelFromJson(json);

  factory ActivitiesDetailsModel.toJson(Map<String, dynamic> json) =>
      _$ActivitiesDetailsModelFromJson(json);
}
