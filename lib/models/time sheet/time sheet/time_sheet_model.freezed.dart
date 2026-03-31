// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_sheet_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TimeSheetModel _$TimeSheetModelFromJson(Map<String, dynamic> json) {
  return _TimeSheetModel.fromJson(json);
}

/// @nodoc
mixin _$TimeSheetModel {
  @JsonKey(name: 'activityId')
  int? get activityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'activityName')
  String? get activityName => throw _privateConstructorUsedError;
  @JsonKey(name: 'comments')
  String? get comments => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdOn')
  DateTime? get createdOn => throw _privateConstructorUsedError;
  @JsonKey(name: 'dayDate')
  String? get dayDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'employeeId')
  int? get employeeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'hours')
  int? get hours => throw _privateConstructorUsedError;
  @JsonKey(name: 'modifiedBy')
  String? get modifiedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'modifiedOn')
  DateTime? get modifiedOn => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'timeActivityId')
  int? get timeActivityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'timeActivityName')
  String? get timeActivityName => throw _privateConstructorUsedError;
  @JsonKey(name: 'timesheetId')
  int? get timesheetId => throw _privateConstructorUsedError;
  @JsonKey(name: 'versionNumber')
  int? get versionNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'managerInputHours')
  int? get managerInputHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'managerComments')
  String? get managerComments => throw _privateConstructorUsedError;

  /// Serializes this TimeSheetModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeSheetModelCopyWith<TimeSheetModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeSheetModelCopyWith<$Res> {
  factory $TimeSheetModelCopyWith(
    TimeSheetModel value,
    $Res Function(TimeSheetModel) then,
  ) = _$TimeSheetModelCopyWithImpl<$Res, TimeSheetModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'activityName') String? activityName,
    @JsonKey(name: 'comments') String? comments,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') DateTime? createdOn,
    @JsonKey(name: 'dayDate') String? dayDate,
    @JsonKey(name: 'employeeId') int? employeeId,
    @JsonKey(name: 'hours') int? hours,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') DateTime? modifiedOn,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'timeActivityId') int? timeActivityId,
    @JsonKey(name: 'timeActivityName') String? timeActivityName,
    @JsonKey(name: 'timesheetId') int? timesheetId,
    @JsonKey(name: 'versionNumber') int? versionNumber,
    @JsonKey(name: 'managerInputHours') int? managerInputHours,
    @JsonKey(name: 'managerComments') String? managerComments,
  });
}

/// @nodoc
class _$TimeSheetModelCopyWithImpl<$Res, $Val extends TimeSheetModel>
    implements $TimeSheetModelCopyWith<$Res> {
  _$TimeSheetModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = freezed,
    Object? activityName = freezed,
    Object? comments = freezed,
    Object? createdBy = freezed,
    Object? createdOn = freezed,
    Object? dayDate = freezed,
    Object? employeeId = freezed,
    Object? hours = freezed,
    Object? modifiedBy = freezed,
    Object? modifiedOn = freezed,
    Object? status = freezed,
    Object? timeActivityId = freezed,
    Object? timeActivityName = freezed,
    Object? timesheetId = freezed,
    Object? versionNumber = freezed,
    Object? managerInputHours = freezed,
    Object? managerComments = freezed,
  }) {
    return _then(
      _value.copyWith(
            activityId: freezed == activityId
                ? _value.activityId
                : activityId // ignore: cast_nullable_to_non_nullable
                      as int?,
            activityName: freezed == activityName
                ? _value.activityName
                : activityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            comments: freezed == comments
                ? _value.comments
                : comments // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdOn: freezed == createdOn
                ? _value.createdOn
                : createdOn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            dayDate: freezed == dayDate
                ? _value.dayDate
                : dayDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            employeeId: freezed == employeeId
                ? _value.employeeId
                : employeeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            hours: freezed == hours
                ? _value.hours
                : hours // ignore: cast_nullable_to_non_nullable
                      as int?,
            modifiedBy: freezed == modifiedBy
                ? _value.modifiedBy
                : modifiedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            modifiedOn: freezed == modifiedOn
                ? _value.modifiedOn
                : modifiedOn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeActivityId: freezed == timeActivityId
                ? _value.timeActivityId
                : timeActivityId // ignore: cast_nullable_to_non_nullable
                      as int?,
            timeActivityName: freezed == timeActivityName
                ? _value.timeActivityName
                : timeActivityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            timesheetId: freezed == timesheetId
                ? _value.timesheetId
                : timesheetId // ignore: cast_nullable_to_non_nullable
                      as int?,
            versionNumber: freezed == versionNumber
                ? _value.versionNumber
                : versionNumber // ignore: cast_nullable_to_non_nullable
                      as int?,
            managerInputHours: freezed == managerInputHours
                ? _value.managerInputHours
                : managerInputHours // ignore: cast_nullable_to_non_nullable
                      as int?,
            managerComments: freezed == managerComments
                ? _value.managerComments
                : managerComments // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimeSheetModelImplCopyWith<$Res>
    implements $TimeSheetModelCopyWith<$Res> {
  factory _$$TimeSheetModelImplCopyWith(
    _$TimeSheetModelImpl value,
    $Res Function(_$TimeSheetModelImpl) then,
  ) = __$$TimeSheetModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'activityName') String? activityName,
    @JsonKey(name: 'comments') String? comments,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') DateTime? createdOn,
    @JsonKey(name: 'dayDate') String? dayDate,
    @JsonKey(name: 'employeeId') int? employeeId,
    @JsonKey(name: 'hours') int? hours,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') DateTime? modifiedOn,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'timeActivityId') int? timeActivityId,
    @JsonKey(name: 'timeActivityName') String? timeActivityName,
    @JsonKey(name: 'timesheetId') int? timesheetId,
    @JsonKey(name: 'versionNumber') int? versionNumber,
    @JsonKey(name: 'managerInputHours') int? managerInputHours,
    @JsonKey(name: 'managerComments') String? managerComments,
  });
}

/// @nodoc
class __$$TimeSheetModelImplCopyWithImpl<$Res>
    extends _$TimeSheetModelCopyWithImpl<$Res, _$TimeSheetModelImpl>
    implements _$$TimeSheetModelImplCopyWith<$Res> {
  __$$TimeSheetModelImplCopyWithImpl(
    _$TimeSheetModelImpl _value,
    $Res Function(_$TimeSheetModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = freezed,
    Object? activityName = freezed,
    Object? comments = freezed,
    Object? createdBy = freezed,
    Object? createdOn = freezed,
    Object? dayDate = freezed,
    Object? employeeId = freezed,
    Object? hours = freezed,
    Object? modifiedBy = freezed,
    Object? modifiedOn = freezed,
    Object? status = freezed,
    Object? timeActivityId = freezed,
    Object? timeActivityName = freezed,
    Object? timesheetId = freezed,
    Object? versionNumber = freezed,
    Object? managerInputHours = freezed,
    Object? managerComments = freezed,
  }) {
    return _then(
      _$TimeSheetModelImpl(
        activityId: freezed == activityId
            ? _value.activityId
            : activityId // ignore: cast_nullable_to_non_nullable
                  as int?,
        activityName: freezed == activityName
            ? _value.activityName
            : activityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        comments: freezed == comments
            ? _value.comments
            : comments // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdOn: freezed == createdOn
            ? _value.createdOn
            : createdOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        dayDate: freezed == dayDate
            ? _value.dayDate
            : dayDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        employeeId: freezed == employeeId
            ? _value.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        hours: freezed == hours
            ? _value.hours
            : hours // ignore: cast_nullable_to_non_nullable
                  as int?,
        modifiedBy: freezed == modifiedBy
            ? _value.modifiedBy
            : modifiedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        modifiedOn: freezed == modifiedOn
            ? _value.modifiedOn
            : modifiedOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeActivityId: freezed == timeActivityId
            ? _value.timeActivityId
            : timeActivityId // ignore: cast_nullable_to_non_nullable
                  as int?,
        timeActivityName: freezed == timeActivityName
            ? _value.timeActivityName
            : timeActivityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        timesheetId: freezed == timesheetId
            ? _value.timesheetId
            : timesheetId // ignore: cast_nullable_to_non_nullable
                  as int?,
        versionNumber: freezed == versionNumber
            ? _value.versionNumber
            : versionNumber // ignore: cast_nullable_to_non_nullable
                  as int?,
        managerInputHours: freezed == managerInputHours
            ? _value.managerInputHours
            : managerInputHours // ignore: cast_nullable_to_non_nullable
                  as int?,
        managerComments: freezed == managerComments
            ? _value.managerComments
            : managerComments // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$TimeSheetModelImpl
    with DiagnosticableTreeMixin
    implements _TimeSheetModel {
  const _$TimeSheetModelImpl({
    @JsonKey(name: 'activityId') this.activityId,
    @JsonKey(name: 'activityName') this.activityName,
    @JsonKey(name: 'comments') this.comments,
    @JsonKey(name: 'createdBy') this.createdBy,
    @JsonKey(name: 'createdOn') this.createdOn,
    @JsonKey(name: 'dayDate') this.dayDate,
    @JsonKey(name: 'employeeId') this.employeeId,
    @JsonKey(name: 'hours') this.hours,
    @JsonKey(name: 'modifiedBy') this.modifiedBy,
    @JsonKey(name: 'modifiedOn') this.modifiedOn,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'timeActivityId') this.timeActivityId,
    @JsonKey(name: 'timeActivityName') this.timeActivityName,
    @JsonKey(name: 'timesheetId') this.timesheetId,
    @JsonKey(name: 'versionNumber') this.versionNumber,
    @JsonKey(name: 'managerInputHours') this.managerInputHours,
    @JsonKey(name: 'managerComments') this.managerComments,
  });

  factory _$TimeSheetModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeSheetModelImplFromJson(json);

  @override
  @JsonKey(name: 'activityId')
  final int? activityId;
  @override
  @JsonKey(name: 'activityName')
  final String? activityName;
  @override
  @JsonKey(name: 'comments')
  final String? comments;
  @override
  @JsonKey(name: 'createdBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'createdOn')
  final DateTime? createdOn;
  @override
  @JsonKey(name: 'dayDate')
  final String? dayDate;
  @override
  @JsonKey(name: 'employeeId')
  final int? employeeId;
  @override
  @JsonKey(name: 'hours')
  final int? hours;
  @override
  @JsonKey(name: 'modifiedBy')
  final String? modifiedBy;
  @override
  @JsonKey(name: 'modifiedOn')
  final DateTime? modifiedOn;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'timeActivityId')
  final int? timeActivityId;
  @override
  @JsonKey(name: 'timeActivityName')
  final String? timeActivityName;
  @override
  @JsonKey(name: 'timesheetId')
  final int? timesheetId;
  @override
  @JsonKey(name: 'versionNumber')
  final int? versionNumber;
  @override
  @JsonKey(name: 'managerInputHours')
  final int? managerInputHours;
  @override
  @JsonKey(name: 'managerComments')
  final String? managerComments;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TimeSheetModel(activityId: $activityId, activityName: $activityName, comments: $comments, createdBy: $createdBy, createdOn: $createdOn, dayDate: $dayDate, employeeId: $employeeId, hours: $hours, modifiedBy: $modifiedBy, modifiedOn: $modifiedOn, status: $status, timeActivityId: $timeActivityId, timeActivityName: $timeActivityName, timesheetId: $timesheetId, versionNumber: $versionNumber, managerInputHours: $managerInputHours, managerComments: $managerComments)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TimeSheetModel'))
      ..add(DiagnosticsProperty('activityId', activityId))
      ..add(DiagnosticsProperty('activityName', activityName))
      ..add(DiagnosticsProperty('comments', comments))
      ..add(DiagnosticsProperty('createdBy', createdBy))
      ..add(DiagnosticsProperty('createdOn', createdOn))
      ..add(DiagnosticsProperty('dayDate', dayDate))
      ..add(DiagnosticsProperty('employeeId', employeeId))
      ..add(DiagnosticsProperty('hours', hours))
      ..add(DiagnosticsProperty('modifiedBy', modifiedBy))
      ..add(DiagnosticsProperty('modifiedOn', modifiedOn))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('timeActivityId', timeActivityId))
      ..add(DiagnosticsProperty('timeActivityName', timeActivityName))
      ..add(DiagnosticsProperty('timesheetId', timesheetId))
      ..add(DiagnosticsProperty('versionNumber', versionNumber))
      ..add(DiagnosticsProperty('managerInputHours', managerInputHours))
      ..add(DiagnosticsProperty('managerComments', managerComments));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeSheetModelImpl &&
            (identical(other.activityId, activityId) ||
                other.activityId == activityId) &&
            (identical(other.activityName, activityName) ||
                other.activityName == activityName) &&
            (identical(other.comments, comments) ||
                other.comments == comments) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdOn, createdOn) ||
                other.createdOn == createdOn) &&
            (identical(other.dayDate, dayDate) || other.dayDate == dayDate) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.hours, hours) || other.hours == hours) &&
            (identical(other.modifiedBy, modifiedBy) ||
                other.modifiedBy == modifiedBy) &&
            (identical(other.modifiedOn, modifiedOn) ||
                other.modifiedOn == modifiedOn) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timeActivityId, timeActivityId) ||
                other.timeActivityId == timeActivityId) &&
            (identical(other.timeActivityName, timeActivityName) ||
                other.timeActivityName == timeActivityName) &&
            (identical(other.timesheetId, timesheetId) ||
                other.timesheetId == timesheetId) &&
            (identical(other.versionNumber, versionNumber) ||
                other.versionNumber == versionNumber) &&
            (identical(other.managerInputHours, managerInputHours) ||
                other.managerInputHours == managerInputHours) &&
            (identical(other.managerComments, managerComments) ||
                other.managerComments == managerComments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityId,
    activityName,
    comments,
    createdBy,
    createdOn,
    dayDate,
    employeeId,
    hours,
    modifiedBy,
    modifiedOn,
    status,
    timeActivityId,
    timeActivityName,
    timesheetId,
    versionNumber,
    managerInputHours,
    managerComments,
  );

  /// Create a copy of TimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeSheetModelImplCopyWith<_$TimeSheetModelImpl> get copyWith =>
      __$$TimeSheetModelImplCopyWithImpl<_$TimeSheetModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeSheetModelImplToJson(this);
  }
}

abstract class _TimeSheetModel implements TimeSheetModel {
  const factory _TimeSheetModel({
    @JsonKey(name: 'activityId') final int? activityId,
    @JsonKey(name: 'activityName') final String? activityName,
    @JsonKey(name: 'comments') final String? comments,
    @JsonKey(name: 'createdBy') final String? createdBy,
    @JsonKey(name: 'createdOn') final DateTime? createdOn,
    @JsonKey(name: 'dayDate') final String? dayDate,
    @JsonKey(name: 'employeeId') final int? employeeId,
    @JsonKey(name: 'hours') final int? hours,
    @JsonKey(name: 'modifiedBy') final String? modifiedBy,
    @JsonKey(name: 'modifiedOn') final DateTime? modifiedOn,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'timeActivityId') final int? timeActivityId,
    @JsonKey(name: 'timeActivityName') final String? timeActivityName,
    @JsonKey(name: 'timesheetId') final int? timesheetId,
    @JsonKey(name: 'versionNumber') final int? versionNumber,
    @JsonKey(name: 'managerInputHours') final int? managerInputHours,
    @JsonKey(name: 'managerComments') final String? managerComments,
  }) = _$TimeSheetModelImpl;

  factory _TimeSheetModel.fromJson(Map<String, dynamic> json) =
      _$TimeSheetModelImpl.fromJson;

  @override
  @JsonKey(name: 'activityId')
  int? get activityId;
  @override
  @JsonKey(name: 'activityName')
  String? get activityName;
  @override
  @JsonKey(name: 'comments')
  String? get comments;
  @override
  @JsonKey(name: 'createdBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'createdOn')
  DateTime? get createdOn;
  @override
  @JsonKey(name: 'dayDate')
  String? get dayDate;
  @override
  @JsonKey(name: 'employeeId')
  int? get employeeId;
  @override
  @JsonKey(name: 'hours')
  int? get hours;
  @override
  @JsonKey(name: 'modifiedBy')
  String? get modifiedBy;
  @override
  @JsonKey(name: 'modifiedOn')
  DateTime? get modifiedOn;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'timeActivityId')
  int? get timeActivityId;
  @override
  @JsonKey(name: 'timeActivityName')
  String? get timeActivityName;
  @override
  @JsonKey(name: 'timesheetId')
  int? get timesheetId;
  @override
  @JsonKey(name: 'versionNumber')
  int? get versionNumber;
  @override
  @JsonKey(name: 'managerInputHours')
  int? get managerInputHours;
  @override
  @JsonKey(name: 'managerComments')
  String? get managerComments;

  /// Create a copy of TimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeSheetModelImplCopyWith<_$TimeSheetModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
