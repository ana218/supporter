import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'generic_active_model.g.dart';
part 'generic_active_model.freezed.dart';

@freezed
class GenericActiveModel with _$GenericActiveModel {
  @JsonSerializable(explicitToJson: true)
  const factory GenericActiveModel({
    @JsonKey(name: 'timeActivityId') int? timeActivityId,
    @JsonKey(name: 'timeActivityName') String? timeActivityName,
    @JsonKey(name: 'timeActivityDesc') String? timeActivityDesc,
    @JsonKey(name: 'isActive') String? isActive,
  }) = _GenericActiveModel;
  factory GenericActiveModel.fromJson(Map<String, dynamic> json) =>
      _$GenericActiveModelFromJson(json);

  factory GenericActiveModel.toJson(Map<String, dynamic> json) =>
      _$GenericActiveModelFromJson(json);
}
