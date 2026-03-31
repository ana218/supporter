// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activities_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivitiesDetailsModelImpl _$$ActivitiesDetailsModelImplFromJson(
  Map<String, dynamic> json,
) => _$ActivitiesDetailsModelImpl(
  activityId: (json['activityId'] as num?)?.toInt(),
  subject: json['subject'] as String?,
  notes: json['notes'] as String?,
  dueDate: json['dueDate'] == null
      ? null
      : DateTime.parse(json['dueDate'] as String),
  status: json['status'] as String?,
  objectId: (json['objectId'] as num?)?.toInt(),
  objectType: json['objectType'] as String?,
  activityTypeId: (json['activityTypeId'] as num?)?.toInt(),
  assignee: json['assignee'] as String?,
  creatorName: json['creatorName'] as String?,
  assigneeName: json['assigneeName'] as String?,
  asigneeFullName: json['asigneeFullName'] as String?,
  organizationName: json['organizationName'] as String?,
  dealName: json['dealName'] as String?,
  personName: json['personName'] as String?,
  activityTypeCode: json['activityTypeCode'] as String?,
  meetingAgendaActivityId: (json['meetingAgendaActivityId'] as num?)?.toInt(),
  initiativeId: (json['initiativeId'] as num?)?.toInt(),
  projectId: (json['projectId'] as num?)?.toInt(),
  initiativeType: json['initiativeType'] as String?,
  expectedEffortDays: json['expectedEffortDays'] as String?,
  qcTicketId: (json['qcTicketId'] as num?)?.toInt(),
  componentId: (json['componentId'] as num?)?.toInt(),
  requirementId: (json['requirementId'] as num?)?.toInt(),
  doneDate: json['doneDate'] as String?,
  skillId: (json['skillId'] as num?)?.toInt(),
  designId: (json['designId'] as num?)?.toInt(),
  componentDueDate: json['componentDueDate'] as String?,
  isNotifierSkill: json['isNotifierSkill'] as String?,
);

Map<String, dynamic> _$$ActivitiesDetailsModelImplToJson(
  _$ActivitiesDetailsModelImpl instance,
) => <String, dynamic>{
  'activityId': instance.activityId,
  'subject': instance.subject,
  'notes': instance.notes,
  'dueDate': instance.dueDate?.toIso8601String(),
  'status': instance.status,
  'objectId': instance.objectId,
  'objectType': instance.objectType,
  'activityTypeId': instance.activityTypeId,
  'assignee': instance.assignee,
  'creatorName': instance.creatorName,
  'assigneeName': instance.assigneeName,
  'asigneeFullName': instance.asigneeFullName,
  'organizationName': instance.organizationName,
  'dealName': instance.dealName,
  'personName': instance.personName,
  'activityTypeCode': instance.activityTypeCode,
  'meetingAgendaActivityId': instance.meetingAgendaActivityId,
  'initiativeId': instance.initiativeId,
  'projectId': instance.projectId,
  'initiativeType': instance.initiativeType,
  'expectedEffortDays': instance.expectedEffortDays,
  'qcTicketId': instance.qcTicketId,
  'componentId': instance.componentId,
  'requirementId': instance.requirementId,
  'doneDate': instance.doneDate,
  'skillId': instance.skillId,
  'designId': instance.designId,
  'componentDueDate': instance.componentDueDate,
  'isNotifierSkill': instance.isNotifierSkill,
};
