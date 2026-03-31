// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qc_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$QcTicketModelImpl _$$QcTicketModelImplFromJson(Map<String, dynamic> json) =>
    _$QcTicketModelImpl(
      qcTicketId: (json['qcTicketId'] as num?)?.toInt(),
      ticketTitle: json['ticketTitle'] as String?,
      description: json['description'] as String?,
      componentId: (json['componentId'] as num?)?.toInt(),
      componentName: json['componentName'] as String?,
      ticketTypeId: (json['ticketTypeId'] as num?)?.toInt(),
      severity: json['severity'] as String?,
      priority: json['priority'] as String?,
      createdBy: json['createdBy'] as String?,
      requirementId: (json['requirementId'] as num?)?.toInt(),
      requirementName: json['requirementName'] as String?,
      assignee: (json['assignee'] as num?)?.toInt(),
      userName: json['userName'] as String?,
      submissionDate: json['submissionDate'] as String?,
      skillId: (json['skillId'] as num?)?.toInt(),
      skillName: json['skillName'] as String?,
      ticketType: json['ticketType'] as String?,
      statusId: (json['statusId'] as num?)?.toInt(),
      statusName: json['statusName'] as String?,
      projectId: (json['projectId'] as num?)?.toInt(),
      projectName: json['projectName'] as String?,
      attachmentDTOS: (json['attachmentDTOS'] as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : AttachActivityModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
      commentDTOS: (json['commentDTOS'] as List<dynamic>?)
          ?.map(
            (e) => e == null
                ? null
                : CommentsModel.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    );

Map<String, dynamic> _$$QcTicketModelImplToJson(
  _$QcTicketModelImpl instance,
) => <String, dynamic>{
  'qcTicketId': instance.qcTicketId,
  'ticketTitle': instance.ticketTitle,
  'description': instance.description,
  'componentId': instance.componentId,
  'componentName': instance.componentName,
  'ticketTypeId': instance.ticketTypeId,
  'severity': instance.severity,
  'priority': instance.priority,
  'createdBy': instance.createdBy,
  'requirementId': instance.requirementId,
  'requirementName': instance.requirementName,
  'assignee': instance.assignee,
  'userName': instance.userName,
  'submissionDate': instance.submissionDate,
  'skillId': instance.skillId,
  'skillName': instance.skillName,
  'ticketType': instance.ticketType,
  'statusId': instance.statusId,
  'statusName': instance.statusName,
  'projectId': instance.projectId,
  'projectName': instance.projectName,
  'attachmentDTOS': instance.attachmentDTOS?.map((e) => e?.toJson()).toList(),
  'commentDTOS': instance.commentDTOS?.map((e) => e?.toJson()).toList(),
};
