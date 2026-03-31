import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'req_file_model.g.dart';
part 'req_file_model.freezed.dart';

@freezed
class ReqFileModel with _$ReqFileModel {
  @JsonSerializable(explicitToJson: true)
  const factory ReqFileModel({
    @JsonKey(name: 'requirementId') int? reqID,
    @JsonKey(name: 'requirementName') String? reqName,
  }) = _ReqFileModel;
  factory ReqFileModel.fromJson(Map<String, dynamic> json) =>
      _$ReqFileModelFromJson(json);

  factory ReqFileModel.toJson(Map<String, dynamic> json) =>
      _$ReqFileModelFromJson(json);
}
