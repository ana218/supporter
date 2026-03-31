import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'week_ranges_model.g.dart';
part 'week_ranges_model.freezed.dart';

@freezed
class WeekRangesModel with _$WeekRangesModel {
  @JsonSerializable(explicitToJson: true)
  const factory WeekRangesModel({
    @JsonKey(name: 'weekStartDate') String? weekStartDate,
    @JsonKey(name: 'weekEndDate') String? weekEndDate,
    @JsonKey(name: 'yearWeekNo') String? yearWeekNo,
    @JsonKey(name: 'display') String? display,
  }) = _WeekRangesModel;
  factory WeekRangesModel.fromJson(Map<String, dynamic> json) =>
      _$WeekRangesModelFromJson(json);

  factory WeekRangesModel.toJson(Map<String, dynamic> json) =>
      _$WeekRangesModelFromJson(json);
}
