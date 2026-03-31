import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import '../attendance users/attendance_users_model.dart';

part 'review_meeting_model.g.dart';
part 'review_meeting_model.freezed.dart';

@freezed
class ReviewMeetingModel with _$ReviewMeetingModel {
  @JsonSerializable(explicitToJson: true)
  const factory ReviewMeetingModel({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'meetingName') String? meetingName,
    @JsonKey(name: 'assignAttendees') List<AttenUsersModel?>? assignAttendees,
    @JsonKey(name: 'meetingAgenda') dynamic meetingAgenda,
    @JsonKey(name: 'meetingFlag') String? meetingFlag,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'initiativeName') String? initiativeName,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'projectName') String? projectName,
    @JsonKey(name: 'meetingDate') String? meetingDate,
  }) = _ReviewMeetingModel;
  factory ReviewMeetingModel.fromJson(Map<String, dynamic> json) =>
      _$ReviewMeetingModelFromJson(json);

  factory ReviewMeetingModel.toJson(Map<String, dynamic> json) =>
      _$ReviewMeetingModelFromJson(json);
}
