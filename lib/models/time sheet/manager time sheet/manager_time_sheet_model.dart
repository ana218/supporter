import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'manager_time_sheet_model.g.dart';
part 'manager_time_sheet_model.freezed.dart';

@freezed
class ManagerTimeSheetModel with _$ManagerTimeSheetModel {
  @JsonSerializable(explicitToJson: true)
  const factory ManagerTimeSheetModel({
    @JsonKey(name: 'requestId') int? requestId,
    @JsonKey(name: 'employeeId') int? employeeId,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'versionNumber') int? versionNumber,
    @JsonKey(name: 'weekFrom') String? weekFrom,
    @JsonKey(name: 'weekTo') String? weekTo,
    @JsonKey(name: 'managerComments') String? managerComments,
    @JsonKey(name: 'submissionCount') int? submissionCount,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') String? createdOn,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') String? modifiedOn,
  }) = _ManagerTimeSheetModel;
  factory ManagerTimeSheetModel.fromJson(Map<String, dynamic> json) =>
      _$ManagerTimeSheetModelFromJson(json);

  factory ManagerTimeSheetModel.toJson(Map<String, dynamic> json) =>
      _$ManagerTimeSheetModelFromJson(json);
}
