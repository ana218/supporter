// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manager_time_sheet_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ManagerTimeSheetModel _$ManagerTimeSheetModelFromJson(
  Map<String, dynamic> json,
) {
  return _ManagerTimeSheetModel.fromJson(json);
}

/// @nodoc
mixin _$ManagerTimeSheetModel {
  @JsonKey(name: 'requestId')
  int? get requestId => throw _privateConstructorUsedError;
  @JsonKey(name: 'employeeId')
  int? get employeeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'fullName')
  String? get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'versionNumber')
  int? get versionNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekFrom')
  String? get weekFrom => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekTo')
  String? get weekTo => throw _privateConstructorUsedError;
  @JsonKey(name: 'managerComments')
  String? get managerComments => throw _privateConstructorUsedError;
  @JsonKey(name: 'submissionCount')
  int? get submissionCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdOn')
  String? get createdOn => throw _privateConstructorUsedError;
  @JsonKey(name: 'modifiedBy')
  String? get modifiedBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'modifiedOn')
  String? get modifiedOn => throw _privateConstructorUsedError;

  /// Serializes this ManagerTimeSheetModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ManagerTimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ManagerTimeSheetModelCopyWith<ManagerTimeSheetModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ManagerTimeSheetModelCopyWith<$Res> {
  factory $ManagerTimeSheetModelCopyWith(
    ManagerTimeSheetModel value,
    $Res Function(ManagerTimeSheetModel) then,
  ) = _$ManagerTimeSheetModelCopyWithImpl<$Res, ManagerTimeSheetModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'requestId') int? requestId,
    @JsonKey(name: 'employeeId') int? employeeId,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'versionNumber') int? versionNumber,
    @JsonKey(name: 'weekFrom') String? weekFrom,
    @JsonKey(name: 'weekTo') String? weekTo,
    @JsonKey(name: 'managerComments') String? managerComments,
    @JsonKey(name: 'submissionCount') int? submissionCount,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') String? createdOn,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') String? modifiedOn,
  });
}

/// @nodoc
class _$ManagerTimeSheetModelCopyWithImpl<
  $Res,
  $Val extends ManagerTimeSheetModel
>
    implements $ManagerTimeSheetModelCopyWith<$Res> {
  _$ManagerTimeSheetModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ManagerTimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = freezed,
    Object? employeeId = freezed,
    Object? fullName = freezed,
    Object? status = freezed,
    Object? versionNumber = freezed,
    Object? weekFrom = freezed,
    Object? weekTo = freezed,
    Object? managerComments = freezed,
    Object? submissionCount = freezed,
    Object? createdBy = freezed,
    Object? createdOn = freezed,
    Object? modifiedBy = freezed,
    Object? modifiedOn = freezed,
  }) {
    return _then(
      _value.copyWith(
            requestId: freezed == requestId
                ? _value.requestId
                : requestId // ignore: cast_nullable_to_non_nullable
                      as int?,
            employeeId: freezed == employeeId
                ? _value.employeeId
                : employeeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            fullName: freezed == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            versionNumber: freezed == versionNumber
                ? _value.versionNumber
                : versionNumber // ignore: cast_nullable_to_non_nullable
                      as int?,
            weekFrom: freezed == weekFrom
                ? _value.weekFrom
                : weekFrom // ignore: cast_nullable_to_non_nullable
                      as String?,
            weekTo: freezed == weekTo
                ? _value.weekTo
                : weekTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            managerComments: freezed == managerComments
                ? _value.managerComments
                : managerComments // ignore: cast_nullable_to_non_nullable
                      as String?,
            submissionCount: freezed == submissionCount
                ? _value.submissionCount
                : submissionCount // ignore: cast_nullable_to_non_nullable
                      as int?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdOn: freezed == createdOn
                ? _value.createdOn
                : createdOn // ignore: cast_nullable_to_non_nullable
                      as String?,
            modifiedBy: freezed == modifiedBy
                ? _value.modifiedBy
                : modifiedBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            modifiedOn: freezed == modifiedOn
                ? _value.modifiedOn
                : modifiedOn // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ManagerTimeSheetModelImplCopyWith<$Res>
    implements $ManagerTimeSheetModelCopyWith<$Res> {
  factory _$$ManagerTimeSheetModelImplCopyWith(
    _$ManagerTimeSheetModelImpl value,
    $Res Function(_$ManagerTimeSheetModelImpl) then,
  ) = __$$ManagerTimeSheetModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'requestId') int? requestId,
    @JsonKey(name: 'employeeId') int? employeeId,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'versionNumber') int? versionNumber,
    @JsonKey(name: 'weekFrom') String? weekFrom,
    @JsonKey(name: 'weekTo') String? weekTo,
    @JsonKey(name: 'managerComments') String? managerComments,
    @JsonKey(name: 'submissionCount') int? submissionCount,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'createdOn') String? createdOn,
    @JsonKey(name: 'modifiedBy') String? modifiedBy,
    @JsonKey(name: 'modifiedOn') String? modifiedOn,
  });
}

/// @nodoc
class __$$ManagerTimeSheetModelImplCopyWithImpl<$Res>
    extends
        _$ManagerTimeSheetModelCopyWithImpl<$Res, _$ManagerTimeSheetModelImpl>
    implements _$$ManagerTimeSheetModelImplCopyWith<$Res> {
  __$$ManagerTimeSheetModelImplCopyWithImpl(
    _$ManagerTimeSheetModelImpl _value,
    $Res Function(_$ManagerTimeSheetModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ManagerTimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = freezed,
    Object? employeeId = freezed,
    Object? fullName = freezed,
    Object? status = freezed,
    Object? versionNumber = freezed,
    Object? weekFrom = freezed,
    Object? weekTo = freezed,
    Object? managerComments = freezed,
    Object? submissionCount = freezed,
    Object? createdBy = freezed,
    Object? createdOn = freezed,
    Object? modifiedBy = freezed,
    Object? modifiedOn = freezed,
  }) {
    return _then(
      _$ManagerTimeSheetModelImpl(
        requestId: freezed == requestId
            ? _value.requestId
            : requestId // ignore: cast_nullable_to_non_nullable
                  as int?,
        employeeId: freezed == employeeId
            ? _value.employeeId
            : employeeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        fullName: freezed == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        versionNumber: freezed == versionNumber
            ? _value.versionNumber
            : versionNumber // ignore: cast_nullable_to_non_nullable
                  as int?,
        weekFrom: freezed == weekFrom
            ? _value.weekFrom
            : weekFrom // ignore: cast_nullable_to_non_nullable
                  as String?,
        weekTo: freezed == weekTo
            ? _value.weekTo
            : weekTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        managerComments: freezed == managerComments
            ? _value.managerComments
            : managerComments // ignore: cast_nullable_to_non_nullable
                  as String?,
        submissionCount: freezed == submissionCount
            ? _value.submissionCount
            : submissionCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdOn: freezed == createdOn
            ? _value.createdOn
            : createdOn // ignore: cast_nullable_to_non_nullable
                  as String?,
        modifiedBy: freezed == modifiedBy
            ? _value.modifiedBy
            : modifiedBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        modifiedOn: freezed == modifiedOn
            ? _value.modifiedOn
            : modifiedOn // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ManagerTimeSheetModelImpl
    with DiagnosticableTreeMixin
    implements _ManagerTimeSheetModel {
  const _$ManagerTimeSheetModelImpl({
    @JsonKey(name: 'requestId') this.requestId,
    @JsonKey(name: 'employeeId') this.employeeId,
    @JsonKey(name: 'fullName') this.fullName,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'versionNumber') this.versionNumber,
    @JsonKey(name: 'weekFrom') this.weekFrom,
    @JsonKey(name: 'weekTo') this.weekTo,
    @JsonKey(name: 'managerComments') this.managerComments,
    @JsonKey(name: 'submissionCount') this.submissionCount,
    @JsonKey(name: 'createdBy') this.createdBy,
    @JsonKey(name: 'createdOn') this.createdOn,
    @JsonKey(name: 'modifiedBy') this.modifiedBy,
    @JsonKey(name: 'modifiedOn') this.modifiedOn,
  });

  factory _$ManagerTimeSheetModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManagerTimeSheetModelImplFromJson(json);

  @override
  @JsonKey(name: 'requestId')
  final int? requestId;
  @override
  @JsonKey(name: 'employeeId')
  final int? employeeId;
  @override
  @JsonKey(name: 'fullName')
  final String? fullName;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'versionNumber')
  final int? versionNumber;
  @override
  @JsonKey(name: 'weekFrom')
  final String? weekFrom;
  @override
  @JsonKey(name: 'weekTo')
  final String? weekTo;
  @override
  @JsonKey(name: 'managerComments')
  final String? managerComments;
  @override
  @JsonKey(name: 'submissionCount')
  final int? submissionCount;
  @override
  @JsonKey(name: 'createdBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'createdOn')
  final String? createdOn;
  @override
  @JsonKey(name: 'modifiedBy')
  final String? modifiedBy;
  @override
  @JsonKey(name: 'modifiedOn')
  final String? modifiedOn;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ManagerTimeSheetModel(requestId: $requestId, employeeId: $employeeId, fullName: $fullName, status: $status, versionNumber: $versionNumber, weekFrom: $weekFrom, weekTo: $weekTo, managerComments: $managerComments, submissionCount: $submissionCount, createdBy: $createdBy, createdOn: $createdOn, modifiedBy: $modifiedBy, modifiedOn: $modifiedOn)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ManagerTimeSheetModel'))
      ..add(DiagnosticsProperty('requestId', requestId))
      ..add(DiagnosticsProperty('employeeId', employeeId))
      ..add(DiagnosticsProperty('fullName', fullName))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('versionNumber', versionNumber))
      ..add(DiagnosticsProperty('weekFrom', weekFrom))
      ..add(DiagnosticsProperty('weekTo', weekTo))
      ..add(DiagnosticsProperty('managerComments', managerComments))
      ..add(DiagnosticsProperty('submissionCount', submissionCount))
      ..add(DiagnosticsProperty('createdBy', createdBy))
      ..add(DiagnosticsProperty('createdOn', createdOn))
      ..add(DiagnosticsProperty('modifiedBy', modifiedBy))
      ..add(DiagnosticsProperty('modifiedOn', modifiedOn));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManagerTimeSheetModelImpl &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.versionNumber, versionNumber) ||
                other.versionNumber == versionNumber) &&
            (identical(other.weekFrom, weekFrom) ||
                other.weekFrom == weekFrom) &&
            (identical(other.weekTo, weekTo) || other.weekTo == weekTo) &&
            (identical(other.managerComments, managerComments) ||
                other.managerComments == managerComments) &&
            (identical(other.submissionCount, submissionCount) ||
                other.submissionCount == submissionCount) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.createdOn, createdOn) ||
                other.createdOn == createdOn) &&
            (identical(other.modifiedBy, modifiedBy) ||
                other.modifiedBy == modifiedBy) &&
            (identical(other.modifiedOn, modifiedOn) ||
                other.modifiedOn == modifiedOn));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestId,
    employeeId,
    fullName,
    status,
    versionNumber,
    weekFrom,
    weekTo,
    managerComments,
    submissionCount,
    createdBy,
    createdOn,
    modifiedBy,
    modifiedOn,
  );

  /// Create a copy of ManagerTimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManagerTimeSheetModelImplCopyWith<_$ManagerTimeSheetModelImpl>
  get copyWith =>
      __$$ManagerTimeSheetModelImplCopyWithImpl<_$ManagerTimeSheetModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ManagerTimeSheetModelImplToJson(this);
  }
}

abstract class _ManagerTimeSheetModel implements ManagerTimeSheetModel {
  const factory _ManagerTimeSheetModel({
    @JsonKey(name: 'requestId') final int? requestId,
    @JsonKey(name: 'employeeId') final int? employeeId,
    @JsonKey(name: 'fullName') final String? fullName,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'versionNumber') final int? versionNumber,
    @JsonKey(name: 'weekFrom') final String? weekFrom,
    @JsonKey(name: 'weekTo') final String? weekTo,
    @JsonKey(name: 'managerComments') final String? managerComments,
    @JsonKey(name: 'submissionCount') final int? submissionCount,
    @JsonKey(name: 'createdBy') final String? createdBy,
    @JsonKey(name: 'createdOn') final String? createdOn,
    @JsonKey(name: 'modifiedBy') final String? modifiedBy,
    @JsonKey(name: 'modifiedOn') final String? modifiedOn,
  }) = _$ManagerTimeSheetModelImpl;

  factory _ManagerTimeSheetModel.fromJson(Map<String, dynamic> json) =
      _$ManagerTimeSheetModelImpl.fromJson;

  @override
  @JsonKey(name: 'requestId')
  int? get requestId;
  @override
  @JsonKey(name: 'employeeId')
  int? get employeeId;
  @override
  @JsonKey(name: 'fullName')
  String? get fullName;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'versionNumber')
  int? get versionNumber;
  @override
  @JsonKey(name: 'weekFrom')
  String? get weekFrom;
  @override
  @JsonKey(name: 'weekTo')
  String? get weekTo;
  @override
  @JsonKey(name: 'managerComments')
  String? get managerComments;
  @override
  @JsonKey(name: 'submissionCount')
  int? get submissionCount;
  @override
  @JsonKey(name: 'createdBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'createdOn')
  String? get createdOn;
  @override
  @JsonKey(name: 'modifiedBy')
  String? get modifiedBy;
  @override
  @JsonKey(name: 'modifiedOn')
  String? get modifiedOn;

  /// Create a copy of ManagerTimeSheetModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManagerTimeSheetModelImplCopyWith<_$ManagerTimeSheetModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
