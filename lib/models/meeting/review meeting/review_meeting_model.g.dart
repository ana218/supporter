// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_meeting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReviewMeetingModelImpl _$$ReviewMeetingModelImplFromJson(
  Map<String, dynamic> json,
) => _$ReviewMeetingModelImpl(
  id: (json['id'] as num?)?.toInt(),
  meetingName: json['meetingName'] as String?,
  assignAttendees: (json['assignAttendees'] as List<dynamic>?)
      ?.map(
        (e) => e == null
            ? null
            : AttenUsersModel.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  meetingAgenda: json['meetingAgenda'],
  meetingFlag: json['meetingFlag'] as String?,
  initiativeId: (json['initiativeId'] as num?)?.toInt(),
  initiativeName: json['initiativeName'] as String?,
  projectId: (json['projectId'] as num?)?.toInt(),
  projectName: json['projectName'] as String?,
  meetingDate: json['meetingDate'] as String?,
);

Map<String, dynamic> _$$ReviewMeetingModelImplToJson(
  _$ReviewMeetingModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'meetingName': instance.meetingName,
  'assignAttendees': instance.assignAttendees?.map((e) => e?.toJson()).toList(),
  'meetingAgenda': instance.meetingAgenda,
  'meetingFlag': instance.meetingFlag,
  'initiativeId': instance.initiativeId,
  'initiativeName': instance.initiativeName,
  'projectId': instance.projectId,
  'projectName': instance.projectName,
  'meetingDate': instance.meetingDate,
};
