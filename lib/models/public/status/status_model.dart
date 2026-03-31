import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'status_model.g.dart';
part 'status_model.freezed.dart';

@freezed
class StatusModel with _$StatusModel {
  @JsonSerializable(explicitToJson: true)
  const factory StatusModel({
    @JsonKey(name: 'statusId') int? statusId,
    @JsonKey(name: 'statusName') String? statusName,
  }) = _StatusModel;
  factory StatusModel.fromJson(Map<String, dynamic> json) =>
      _$StatusModelFromJson(json);

  factory StatusModel.toJson(Map<String, dynamic> json) =>
      _$StatusModelFromJson(json);
}
