import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'projects_model.g.dart';
part 'projects_model.freezed.dart';

@freezed
class ProjectsModel with _$ProjectsModel {
  @JsonSerializable(explicitToJson: true)
  const factory ProjectsModel({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'status') String? status,
  }) = _ProjectsModel;
  factory ProjectsModel.fromJson(Map<String, dynamic> json) =>
      _$ProjectsModelFromJson(json);

  factory ProjectsModel.toJson(Map<String, dynamic> json) =>
      _$ProjectsModelFromJson(json);
}
