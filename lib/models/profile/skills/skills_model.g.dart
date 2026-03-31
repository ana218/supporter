// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'skills_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SkillsModelImpl _$$SkillsModelImplFromJson(Map<String, dynamic> json) =>
    _$SkillsModelImpl(
      skillId: (json['skillId'] as num?)?.toInt(),
      skillName: json['skillName'] as String?,
    );

Map<String, dynamic> _$$SkillsModelImplToJson(_$SkillsModelImpl instance) =>
    <String, dynamic>{
      'skillId': instance.skillId,
      'skillName': instance.skillName,
    };
