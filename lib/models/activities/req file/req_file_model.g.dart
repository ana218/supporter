// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'req_file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReqFileModelImpl _$$ReqFileModelImplFromJson(Map<String, dynamic> json) =>
    _$ReqFileModelImpl(
      reqID: (json['requirementId'] as num?)?.toInt(),
      reqName: json['requirementName'] as String?,
    );

Map<String, dynamic> _$$ReqFileModelImplToJson(_$ReqFileModelImpl instance) =>
    <String, dynamic>{
      'requirementId': instance.reqID,
      'requirementName': instance.reqName,
    };
