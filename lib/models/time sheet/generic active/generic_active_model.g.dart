// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_active_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GenericActiveModelImpl _$$GenericActiveModelImplFromJson(
  Map<String, dynamic> json,
) => _$GenericActiveModelImpl(
  timeActivityId: (json['timeActivityId'] as num?)?.toInt(),
  timeActivityName: json['timeActivityName'] as String?,
  timeActivityDesc: json['timeActivityDesc'] as String?,
  isActive: json['isActive'] as String?,
);

Map<String, dynamic> _$$GenericActiveModelImplToJson(
  _$GenericActiveModelImpl instance,
) => <String, dynamic>{
  'timeActivityId': instance.timeActivityId,
  'timeActivityName': instance.timeActivityName,
  'timeActivityDesc': instance.timeActivityDesc,
  'isActive': instance.isActive,
};
