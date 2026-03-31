// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_users_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttenUsersModelImpl _$$AttenUsersModelImplFromJson(
  Map<String, dynamic> json,
) => _$AttenUsersModelImpl(
  id: (json['id'] as num?)?.toInt(),
  meetingId: (json['meetingId'] as num?)?.toInt(),
  userId: (json['userId'] as num?)?.toInt(),
  userName: json['userName'] as String?,
  notes: json['notes'] as String?,
  firstName: json['firstName'] as String?,
  fullName: json['fullName'] as String?,
);

Map<String, dynamic> _$$AttenUsersModelImplToJson(
  _$AttenUsersModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'meetingId': instance.meetingId,
  'userId': instance.userId,
  'userName': instance.userName,
  'notes': instance.notes,
  'firstName': instance.firstName,
  'fullName': instance.fullName,
};
