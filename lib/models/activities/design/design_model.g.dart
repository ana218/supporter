// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'design_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ActivityDesignModelImpl _$$ActivityDesignModelImplFromJson(
  Map<String, dynamic> json,
) => _$ActivityDesignModelImpl(
  designId: (json['designId'] as num?)?.toInt(),
  componentId: (json['componentId'] as num?)?.toInt(),
  componentName: json['componentName'] as String?,
  designName: json['designName'] as String?,
  designTypeId: (json['designTypeId'] as num?)?.toInt(),
  skillId: (json['skillId'] as num?)?.toInt(),
  skillName: json['skillName'] as String?,
  designTypeName: json['designTypeName'] as String?,
  designDetails: json['designDetails'] as String?,
  reqDTOS: (json['requirementDTOS'] as List<dynamic>?)
      ?.map(
        (e) =>
            e == null ? null : ReqFileModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  attachmentDTOS: (json['attachmentDTOS'] as List<dynamic>?)
      ?.map(
        (e) => e == null
            ? null
            : AttachActivityModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$$ActivityDesignModelImplToJson(
  _$ActivityDesignModelImpl instance,
) => <String, dynamic>{
  'designId': instance.designId,
  'componentId': instance.componentId,
  'componentName': instance.componentName,
  'designName': instance.designName,
  'designTypeId': instance.designTypeId,
  'skillId': instance.skillId,
  'skillName': instance.skillName,
  'designTypeName': instance.designTypeName,
  'designDetails': instance.designDetails,
  'requirementDTOS': instance.reqDTOS?.map((e) => e?.toJson()).toList(),
  'attachmentDTOS': instance.attachmentDTOS?.map((e) => e?.toJson()).toList(),
};
