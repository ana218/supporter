// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      userId: (json['userId'] as num?)?.toInt(),
      managerId: (json['managerId'] as num?)?.toInt(),
      isManager: json['isManager'] as String?,
      title: json['title'] as String?,
      email: json['email'] as String?,
      socToken: json['socToken'] as String?,
      lname: json['lname'] as String?,
      fname: json['fname'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'managerId': instance.managerId,
      'isManager': instance.isManager,
      'title': instance.title,
      'email': instance.email,
      'socToken': instance.socToken,
      'lname': instance.lname,
      'fname': instance.fname,
    };
