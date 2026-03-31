// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manager_time_sheet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ManagerTimeSheetModelImpl _$$ManagerTimeSheetModelImplFromJson(
  Map<String, dynamic> json,
) => _$ManagerTimeSheetModelImpl(
  requestId: (json['requestId'] as num?)?.toInt(),
  employeeId: (json['employeeId'] as num?)?.toInt(),
  fullName: json['fullName'] as String?,
  status: json['status'] as String?,
  versionNumber: (json['versionNumber'] as num?)?.toInt(),
  weekFrom: json['weekFrom'] as String?,
  weekTo: json['weekTo'] as String?,
  managerComments: json['managerComments'] as String?,
  submissionCount: (json['submissionCount'] as num?)?.toInt(),
  createdBy: json['createdBy'] as String?,
  createdOn: json['createdOn'] as String?,
  modifiedBy: json['modifiedBy'] as String?,
  modifiedOn: json['modifiedOn'] as String?,
);

Map<String, dynamic> _$$ManagerTimeSheetModelImplToJson(
  _$ManagerTimeSheetModelImpl instance,
) => <String, dynamic>{
  'requestId': instance.requestId,
  'employeeId': instance.employeeId,
  'fullName': instance.fullName,
  'status': instance.status,
  'versionNumber': instance.versionNumber,
  'weekFrom': instance.weekFrom,
  'weekTo': instance.weekTo,
  'managerComments': instance.managerComments,
  'submissionCount': instance.submissionCount,
  'createdBy': instance.createdBy,
  'createdOn': instance.createdOn,
  'modifiedBy': instance.modifiedBy,
  'modifiedOn': instance.modifiedOn,
};
