import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'skills_model.g.dart';
part 'skills_model.freezed.dart';

@freezed
class SkillsModel with _$SkillsModel {
  @JsonSerializable(explicitToJson: true)
  const factory SkillsModel({
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
  }) = _SkillsModel;
  factory SkillsModel.fromJson(Map<String, dynamic> json) =>
      _$SkillsModelFromJson(json);

  factory SkillsModel.toJson(Map<String, dynamic> json) =>
      _$SkillsModelFromJson(json);
}
