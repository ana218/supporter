import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'assignee_model.g.dart';
part 'assignee_model.freezed.dart';

@freezed
class AssigneeModel with _$AssigneeModel {
  @JsonSerializable(explicitToJson: true)
  const factory AssigneeModel({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'lastName') String? lastName,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(name: 'lowerFullName') String? lowerFullName,
    @JsonKey(name: 'managerId') int? managerId,
    // 👇 Local UI-only field
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isSelect,
  }) = _AssigneeModel;
  factory AssigneeModel.fromJson(Map<String, dynamic> json) =>
      _$AssigneeModelFromJson(json);

  factory AssigneeModel.toJson(Map<String, dynamic> json) =>
      _$AssigneeModelFromJson(json);
}
