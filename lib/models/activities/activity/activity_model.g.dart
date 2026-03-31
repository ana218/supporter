// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityModelImpl _$$ActivityModelImplFromJson(Map<String, dynamic> json) =>
    _$ActivityModelImpl(
      activityId: (json['activityId'] as num?)?.toInt(),
      subject: json['subject'] as String?,
      notes: json['notes'] as String?,
      dueDate: json['dueDate'] as String?,
      status: json['status'] as String?,
      objectId: (json['objectId'] as num?)?.toInt(),
      objectType: json['objectType'] as String?,
      activityTypeId: (json['activityTypeId'] as num?)?.toInt(),
      assignee: (json['assignee'] as num?)?.toInt(),
      isDeleted: json['isDeleted'] as String?,
      createdBy: json['createdBy'] as String?,
      createdOn: json['createdOn'] == null
          ? null
          : DateTime.parse(json['createdOn'] as String),
      modifiedBy: json['modifiedBy'] as String?,
      modifiedOn: json['modifiedOn'] == null
          ? null
          : DateTime.parse(json['modifiedOn'] as String),
      creatorName: json['creatorName'] as String?,
      organizationName: json['organizationName'] as String?,
      dealName: json['dealName'] as String?,
      assigneeName: json['assigneeName'] as String?,
      personName: json['personName'] as String?,
      activityTypeCode: json['activityTypeCode'] as String?,
      meetingAgendaActivityId: (json['meetingAgendaActivityId'] as num?)
          ?.toInt(),
      initiativeId: (json['initiativeId'] as num?)?.toInt(),
      projectId: (json['projectId'] as num?)?.toInt(),
      initiativeType: json['initiativeType'] as String?,
      assigneeFullName: json['assigneeFullName'] as String?,
      expectedEffortDays: (json['expectedEffortDays'] as num?)?.toInt(),
      qcTicketId: (json['qcTicketId'] as num?)?.toInt(),
      componentId: (json['componentId'] as num?)?.toInt(),
      requirementId: (json['requirementId'] as num?)?.toInt(),
      doneDate: json['doneDate'] as String?,
      skillId: (json['skillId'] as num?)?.toInt(),
      designId: (json['designId'] as num?)?.toInt(),
      componentDueDate: json['componentDueDate'] as String?,
      isNotifierSkill: json['isNotifierSkill'] as String?,
    );

Map<String, dynamic> _$$ActivityModelImplToJson(_$ActivityModelImpl instance) =>
    <String, dynamic>{
      'activityId': instance.activityId,
      'subject': instance.subject,
      'notes': instance.notes,
      'dueDate': instance.dueDate,
      'status': instance.status,
      'objectId': instance.objectId,
      'objectType': instance.objectType,
      'activityTypeId': instance.activityTypeId,
      'assignee': instance.assignee,
      'isDeleted': instance.isDeleted,
      'createdBy': instance.createdBy,
      'createdOn': instance.createdOn?.toIso8601String(),
      'modifiedBy': instance.modifiedBy,
      'modifiedOn': instance.modifiedOn?.toIso8601String(),
      'creatorName': instance.creatorName,
      'organizationName': instance.organizationName,
      'dealName': instance.dealName,
      'assigneeName': instance.assigneeName,
      'personName': instance.personName,
      'activityTypeCode': instance.activityTypeCode,
      'meetingAgendaActivityId': instance.meetingAgendaActivityId,
      'initiativeId': instance.initiativeId,
      'projectId': instance.projectId,
      'initiativeType': instance.initiativeType,
      'assigneeFullName': instance.assigneeFullName,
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
