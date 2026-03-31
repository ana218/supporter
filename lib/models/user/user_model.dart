import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'user_model.g.dart';
part 'user_model.freezed.dart';

@freezed
class UserModel with _$UserModel {
  @JsonSerializable(explicitToJson: true)
  const factory UserModel({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'managerId') int? managerId,
    @JsonKey(name: 'isManager') String? isManager,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'socToken') String? socToken,
    @JsonKey(name: 'lname') String? lname,
    @JsonKey(name: 'fname') String? fname,
  }) = _UserModel;
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.toJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
