import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'reminder_model.g.dart';
part 'reminder_model.freezed.dart';

@freezed
class ReminderModel with _$ReminderModel {
  @JsonSerializable(explicitToJson: true, checked: true, includeIfNull: false)
  const factory ReminderModel({
    @JsonKey(name: "id") int? id,
    @JsonKey(name: "user_id") int? userId,
    @JsonKey(name: "message") String? message,
    @JsonKey(name: "remind_at") DateTime? remindAt,
    // @JsonKey(name: "sent_at") String? sentAt,
    // @JsonKey(name: "notified") int? notified,
    @JsonKey(name: "created_at") DateTime? createdAt,
    @JsonKey(name: "updated_at") DateTime? updatedAt,
  }) = _ReminderModel;

  factory ReminderModel.empty() => const ReminderModel();

  factory ReminderModel.fromJson(Map<String, dynamic> json) =>
      _$ReminderModelFromJson(json);

  factory ReminderModel.toJson(Map<String, dynamic> json) =>
      _$ReminderModelFromJson(json);
}
