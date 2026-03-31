import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'agenda_model.g.dart';
part 'agenda_model.freezed.dart';

@freezed
class AgendaModel with _$AgendaModel {
  @JsonSerializable(explicitToJson: true)
  const factory AgendaModel({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'action') String? action,
    @JsonKey(name: 'assignee') String? assignee,
    @JsonKey(name: 'meetingId') int? meetingId,
  }) = _AgendaModel;
  factory AgendaModel.fromJson(Map<String, dynamic> json) =>
      _$AgendaModelFromJson(json);

  factory AgendaModel.toJson(Map<String, dynamic> json) =>
      _$AgendaModelFromJson(json);
}
