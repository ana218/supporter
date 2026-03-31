// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agenda_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AgendaModelImpl _$$AgendaModelImplFromJson(Map<String, dynamic> json) =>
    _$AgendaModelImpl(
      id: (json['id'] as num?)?.toInt(),
      action: json['action'] as String?,
      assignee: json['assignee'] as String?,
      meetingId: (json['meetingId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$AgendaModelImplToJson(_$AgendaModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'action': instance.action,
      'assignee': instance.assignee,
      'meetingId': instance.meetingId,
    };
