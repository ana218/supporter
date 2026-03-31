// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'initiatives_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InitiativesModelImpl _$$InitiativesModelImplFromJson(
  Map<String, dynamic> json,
) => _$InitiativesModelImpl(
  initiativeId: (json['initiativeId'] as num?)?.toInt(),
  initiativeName: json['initiativeName'] as String?,
  initiativeEname: json['initiativeEname'] as String?,
);

Map<String, dynamic> _$$InitiativesModelImplToJson(
  _$InitiativesModelImpl instance,
) => <String, dynamic>{
  'initiativeId': instance.initiativeId,
  'initiativeName': instance.initiativeName,
  'initiativeEname': instance.initiativeEname,
};
