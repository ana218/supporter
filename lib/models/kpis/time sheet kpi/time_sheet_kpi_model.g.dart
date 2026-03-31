// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_sheet_kpi_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimeSheetKpiModelImpl _$$TimeSheetKpiModelImplFromJson(
  Map<String, dynamic> json,
) => _$TimeSheetKpiModelImpl(
  approvedHours: (json['approvedHours'] as num?)?.toDouble(),
  submissionHours: (json['submissionHours'] as num?)?.toDouble(),
  varianceHours: (json['varianceHours'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$TimeSheetKpiModelImplToJson(
  _$TimeSheetKpiModelImpl instance,
) => <String, dynamic>{
  'approvedHours': instance.approvedHours,
  'submissionHours': instance.submissionHours,
  'varianceHours': instance.varianceHours,
};
