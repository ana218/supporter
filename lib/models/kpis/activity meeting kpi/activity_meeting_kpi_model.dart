import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'activity_meeting_kpi_model.g.dart';
part 'activity_meeting_kpi_model.freezed.dart';

@freezed
class ActivityMeetingKpiModel with _$ActivityMeetingKpiModel {
  @JsonSerializable(explicitToJson: true)
  const factory ActivityMeetingKpiModel({
    @JsonKey(name: 'totalActivities') int? totalActivities,
    @JsonKey(name: 'completedOnTime') int? completedOnTime,
    @JsonKey(name: 'completedLate') int? completedLate,
    @JsonKey(name: 'inProgressOnTrack') double? inProgressOnTrack,
    @JsonKey(name: 'inProgressDelayed') double? inProgressDelayed,
    @JsonKey(name: 'completionPercentage') double? completionPercentage,
    @JsonKey(name: 'delayPercentage') double? delayPercentage,
    @JsonKey(name: 'inProgressPercentage') double? inProgressPercentage,
  }) = _ActivityMeetingKpiModel;
  factory ActivityMeetingKpiModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityMeetingKpiModelFromJson(json);

  factory ActivityMeetingKpiModel.toJson(Map<String, dynamic> json) =>
      _$ActivityMeetingKpiModelFromJson(json);
}
