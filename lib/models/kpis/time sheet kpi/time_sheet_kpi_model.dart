import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'time_sheet_kpi_model.g.dart';
part 'time_sheet_kpi_model.freezed.dart';

@freezed
class TimeSheetKpiModel with _$TimeSheetKpiModel {
  @JsonSerializable(explicitToJson: true)
  const factory TimeSheetKpiModel({
    @JsonKey(name: 'approvedHours') double? approvedHours,
    @JsonKey(name: 'submissionHours') double? submissionHours,
    @JsonKey(name: 'varianceHours') double? varianceHours,
  }) = _TimeSheetKpiModel;
  factory TimeSheetKpiModel.fromJson(Map<String, dynamic> json) =>
      _$TimeSheetKpiModelFromJson(json);

  factory TimeSheetKpiModel.toJson(Map<String, dynamic> json) =>
      _$TimeSheetKpiModelFromJson(json);
}
