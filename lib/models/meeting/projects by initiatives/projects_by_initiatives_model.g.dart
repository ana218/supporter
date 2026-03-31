// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'projects_by_initiatives_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProjectsByInitiativesModelImpl _$$ProjectsByInitiativesModelImplFromJson(
  Map<String, dynamic> json,
) => _$ProjectsByInitiativesModelImpl(
  projectId: (json['projectId'] as num?)?.toInt(),
  projectCode: json['projectCode'] as String?,
  projectName: json['projectName'] as String?,
  projectEname: json['projectEname'] as String?,
  projectDesc: json['projectDesc'] as String?,
  projectType: json['projectType'] as String?,
);

Map<String, dynamic> _$$ProjectsByInitiativesModelImplToJson(
  _$ProjectsByInitiativesModelImpl instance,
) => <String, dynamic>{
  'projectId': instance.projectId,
  'projectCode': instance.projectCode,
  'projectName': instance.projectName,
  'projectEname': instance.projectEname,
  'projectDesc': instance.projectDesc,
  'projectType': instance.projectType,
};
