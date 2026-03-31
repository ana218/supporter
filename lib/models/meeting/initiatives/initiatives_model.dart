import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'initiatives_model.g.dart';
part 'initiatives_model.freezed.dart';

@freezed
class InitiativesModel with _$InitiativesModel {
  @JsonSerializable(explicitToJson: true)
  const factory InitiativesModel({
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'initiativeName') String? initiativeName,
    @JsonKey(name: 'initiativeEname') String? initiativeEname,
  }) = _InitiativesModel;
  factory InitiativesModel.fromJson(Map<String, dynamic> json) =>
      _$InitiativesModelFromJson(json);

  factory InitiativesModel.toJson(Map<String, dynamic> json) =>
      _$InitiativesModelFromJson(json);
}
