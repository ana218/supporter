import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'time_sheet_model.g.dart';
part 'time_sheet_model.freezed.dart';

@freezed
class TimeSheetModel with _$TimeSheetModel {
  @JsonSerializable(explicitToJson: true)
  const factory TimeSheetModel({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'activityName') String? activityName,
    @JsonKey(name: 'comments') String? comments,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') DateTime? createdOn,
    @JsonKey(name: 'dayDate') String? dayDate,
    @JsonKey(name: 'employeeId') int? employeeId,
    @JsonKey(name: 'hours') int? hours,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') DateTime? modifiedOn,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'timeActivityId') int? timeActivityId,
    @JsonKey(name: 'timeActivityName') String? timeActivityName,
    @JsonKey(name: 'timesheetId') int? timesheetId,
    @JsonKey(name: 'versionNumber') int? versionNumber,
    @JsonKey(name: 'managerInputHours') int? managerInputHours,
    @JsonKey(name: 'managerComments') String? managerComments,
  }) = _TimeSheetModel;
  factory TimeSheetModel.fromJson(Map<String, dynamic> json) =>
      _$TimeSheetModelFromJson(json);

  factory TimeSheetModel.toJson(Map<String, dynamic> json) =>
      _$TimeSheetModelFromJson(json);
}
