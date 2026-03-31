// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignee_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssigneeModelImpl _$$AssigneeModelImplFromJson(Map<String, dynamic> json) =>
    _$AssigneeModelImpl(
      userId: (json['userId'] as num?)?.toInt(),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      userName: json['userName'] as String?,
      fullName: json['fullName'] as String?,
      lowerFullName: json['lowerFullName'] as String?,
      managerId: (json['managerId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$AssigneeModelImplToJson(_$AssigneeModelImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'userName': instance.userName,
      'fullName': instance.fullName,
      'lowerFullName': instance.lowerFullName,
      'managerId': instance.managerId,
    };
