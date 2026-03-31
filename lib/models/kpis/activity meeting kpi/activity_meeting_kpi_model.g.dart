// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_meeting_kpi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityMeetingKpiModelImpl _$$ActivityMeetingKpiModelImplFromJson(
  Map<String, dynamic> json,
) => _$ActivityMeetingKpiModelImpl(
  totalActivities: (json['totalActivities'] as num?)?.toInt(),
  completedOnTime: (json['completedOnTime'] as num?)?.toInt(),
  completedLate: (json['completedLate'] as num?)?.toInt(),
  inProgressOnTrack: (json['inProgressOnTrack'] as num?)?.toDouble(),
  inProgressDelayed: (json['inProgressDelayed'] as num?)?.toDouble(),
  completionPercentage: (json['completionPercentage'] as num?)?.toDouble(),
  delayPercentage: (json['delayPercentage'] as num?)?.toDouble(),
  inProgressPercentage: (json['inProgressPercentage'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$ActivityMeetingKpiModelImplToJson(
  _$ActivityMeetingKpiModelImpl instance,
) => <String, dynamic>{
  'totalActivities': instance.totalActivities,
  'completedOnTime': instance.completedOnTime,
  'completedLate': instance.completedLate,
  'inProgressOnTrack': instance.inProgressOnTrack,
  'inProgressDelayed': instance.inProgressDelayed,
  'completionPercentage': instance.completionPercentage,
  'delayPercentage': instance.delayPercentage,
  'inProgressPercentage': instance.inProgressPercentage,
};
