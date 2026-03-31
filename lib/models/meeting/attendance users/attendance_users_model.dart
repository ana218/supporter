import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'attendance_users_model.g.dart';
part 'attendance_users_model.freezed.dart';

@freezed
class AttenUsersModel with _$AttenUsersModel {
  @JsonSerializable(explicitToJson: true)
  const factory AttenUsersModel({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'meetingId') int? meetingId,
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'fullName') String? fullName,
    // 👇 Local UI-only field
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool isSelect,
  }) = _AttenUsersModel;
  factory AttenUsersModel.fromJson(Map<String, dynamic> json) =>
      _$AttenUsersModelFromJson(json);

  factory AttenUsersModel.toJson(Map<String, dynamic> json) =>
      _$AttenUsersModelFromJson(json);
}
