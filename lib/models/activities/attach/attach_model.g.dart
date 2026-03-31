// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attach_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttachActivityModelImpl _$$AttachActivityModelImplFromJson(
  Map<String, dynamic> json,
) => _$AttachActivityModelImpl(
  attachmentID: (json['attachmentID'] as num?)?.toInt(),
  fileName: json['fileName'] as String?,
);

Map<String, dynamic> _$$AttachActivityModelImplToJson(
  _$AttachActivityModelImpl instance,
) => <String, dynamic>{
  'attachmentID': instance.attachmentID,
  'fileName': instance.fileName,
};
