// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_sheet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TimeSheetModelImpl _$$TimeSheetModelImplFromJson(Map<String, dynamic> json) =>
    _$TimeSheetModelImpl(
      activityId: (json['activityId'] as num?)?.toInt(),
      activityName: json['activityName'] as String?,
      comments: json['comments'] as String?,
      createdBy: json['createdBy'] as String?,
      createdOn: json['createdOn'] == null
          ? null
          : DateTime.parse(json['createdOn'] as String),
      dayDate: json['dayDate'] as String?,
      employeeId: (json['employeeId'] as num?)?.toInt(),
      hours: (json['hours'] as num?)?.toInt(),
      modifiedBy: json['modifiedBy'] as String?,
      modifiedOn: json['modifiedOn'] == null
          ? null
          : DateTime.parse(json['modifiedOn'] as String),
      status: json['status'] as String?,
      timeActivityId: (json['timeActivityId'] as num?)?.toInt(),
      timeActivityName: json['timeActivityName'] as String?,
      timesheetId: (json['timesheetId'] as num?)?.toInt(),
      versionNumber: (json['versionNumber'] as num?)?.toInt(),
      managerInputHours: (json['managerInputHours'] as num?)?.toInt(),
      managerComments: json['managerComments'] as String?,
    );

Map<String, dynamic> _$$TimeSheetModelImplToJson(
  _$TimeSheetModelImpl instance,
) => <String, dynamic>{
  'activityId': instance.activityId,
  'activityName': instance.activityName,
  'comments': instance.comments,
  'createdBy': instance.createdBy,
  'createdOn': instance.createdOn?.toIso8601String(),
  'dayDate': instance.dayDate,
  'employeeId': instance.employeeId,
  'hours': instance.hours,
  'modifiedBy': instance.modifiedBy,
  'modifiedOn': instance.modifiedOn?.toIso8601String(),
  'status': instance.status,
  'timeActivityId': instance.timeActivityId,
  'timeActivityName': instance.timeActivityName,
  'timesheetId': instance.timesheetId,
  'versionNumber': instance.versionNumber,
  'managerInputHours': instance.managerInputHours,
  'managerComments': instance.managerComments,
};
