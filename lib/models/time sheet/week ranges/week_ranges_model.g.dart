// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'week_ranges_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeekRangesModelImpl _$$WeekRangesModelImplFromJson(
  Map<String, dynamic> json,
) => _$WeekRangesModelImpl(
  weekStartDate: json['weekStartDate'] as String?,
  weekEndDate: json['weekEndDate'] as String?,
  yearWeekNo: json['yearWeekNo'] as String?,
  display: json['display'] as String?,
);

Map<String, dynamic> _$$WeekRangesModelImplToJson(
  _$WeekRangesModelImpl instance,
) => <String, dynamic>{
  'weekStartDate': instance.weekStartDate,
  'weekEndDate': instance.weekEndDate,
  'yearWeekNo': instance.yearWeekNo,
  'display': instance.display,
};
