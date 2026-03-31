import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'projects_by_initiatives_model.g.dart';
part 'projects_by_initiatives_model.freezed.dart';

@freezed
class ProjectsByInitiativesModel with _$ProjectsByInitiativesModel {
  @JsonSerializable(explicitToJson: true)
  const factory ProjectsByInitiativesModel({
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'projectCode') String? projectCode,
    @JsonKey(name: 'projectName') String? projectName,
    @JsonKey(name: 'projectEname') String? projectEname,
    @JsonKey(name: 'projectDesc') String? projectDesc,
    @JsonKey(name: 'projectType') String? projectType,
  }) = _ProjectsByInitiativesModel;
  factory ProjectsByInitiativesModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectsByInitiativesModelFromJson(json);

  factory ProjectsByInitiativesModel.toJson(Map<String, dynamic> json) =>
      _$ProjectsByInitiativesModelFromJson(json);
}
