// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'requirement_ticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RequirementTicketModelImpl _$$RequirementTicketModelImplFromJson(
  Map<String, dynamic> json,
) => _$RequirementTicketModelImpl(
  requirementId: (json['requirementId'] as num?)?.toInt(),
  requirementName: json['requirementName'] as String?,
  componentId: (json['componentId'] as num?)?.toInt(),
  componentName: json['componentName'] as String?,
  skillId: (json['skillId'] as num?)?.toInt(),
  skillName: json['skillName'] as String?,
  relatedRequirements: json['relatedRequirements'] as String?,
  requirementDetails: json['requirementDetails'] as String?,
  attachmentDTOS: (json['attachmentDTOS'] as List<dynamic>?)
      ?.map(
        (e) => e == null
            ? null
            : AttachActivityModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$$RequirementTicketModelImplToJson(
  _$RequirementTicketModelImpl instance,
) => <String, dynamic>{
  'requirementId': instance.requirementId,
  'requirementName': instance.requirementName,
  'componentId': instance.componentId,
  'componentName': instance.componentName,
  'skillId': instance.skillId,
  'skillName': instance.skillName,
  'relatedRequirements': instance.relatedRequirements,
  'requirementDetails': instance.requirementDetails,
  'attachmentDTOS': instance.attachmentDTOS?.map((e) => e?.toJson()).toList(),
};
