// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectsModelImpl _$$ProjectsModelImplFromJson(Map<String, dynamic> json) =>
    _$ProjectsModelImpl(
      activityId: (json['activityId'] as num?)?.toInt(),
      subject: json['subject'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$$ProjectsModelImplToJson(_$ProjectsModelImpl instance) =>
    <String, dynamic>{
      'activityId': instance.activityId,
      'subject': instance.subject,
      'status': instance.status,
    };
