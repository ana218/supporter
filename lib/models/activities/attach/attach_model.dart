import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'attach_model.g.dart';
part 'attach_model.freezed.dart';

@freezed
class AttachActivityModel with _$AttachActivityModel {
  @JsonSerializable(explicitToJson: true)
  const factory AttachActivityModel({
    @JsonKey(name: 'attachmentID') int? attachmentID,
    @JsonKey(name: 'fileName') String? fileName,
  }) = _AttachActivityModel;
  factory AttachActivityModel.fromJson(Map<String, dynamic> json) =>
      _$AttachActivityModelFromJson(json);

  factory AttachActivityModel.toJson(Map<String, dynamic> json) =>
      _$AttachActivityModelFromJson(json);
}
