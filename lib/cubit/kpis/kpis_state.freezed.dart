// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kpis_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$KpisState {
  RequestStatus get activityKpisStatus => throw _privateConstructorUsedError;
  ActivityMeetingKpiModel? get activityKpis =>
      throw _privateConstructorUsedError;
  RequestStatus get meetingKpisStatus => throw _privateConstructorUsedError;
  ActivityMeetingKpiModel? get meetingKpis =>
      throw _privateConstructorUsedError;
  RequestStatus get timeSheetKpisStatus => throw _privateConstructorUsedError;
  TimeSheetKpiModel? get timeSheetKpis => throw _privateConstructorUsedError;
  int? get month => throw _privateConstructorUsedError;
  int? get year =>
      throw _privateConstructorUsedError; // ========================================
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $KpisStateCopyWith<KpisState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KpisStateCopyWith<$Res> {
  factory $KpisStateCopyWith(KpisState value, $Res Function(KpisState) then) =
      _$KpisStateCopyWithImpl<$Res, KpisState>;
  @useResult
  $Res call({
    RequestStatus activityKpisStatus,
    ActivityMeetingKpiModel? activityKpis,
    RequestStatus meetingKpisStatus,
    ActivityMeetingKpiModel? meetingKpis,
    RequestStatus timeSheetKpisStatus,
    TimeSheetKpiModel? timeSheetKpis,
    int? month,
    int? year,
    String? error,
  });

  $ActivityMeetingKpiModelCopyWith<$Res>? get activityKpis;
  $ActivityMeetingKpiModelCopyWith<$Res>? get meetingKpis;
  $TimeSheetKpiModelCopyWith<$Res>? get timeSheetKpis;
}

/// @nodoc
class _$KpisStateCopyWithImpl<$Res, $Val extends KpisState>
    implements $KpisStateCopyWith<$Res> {
  _$KpisStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityKpisStatus = null,
    Object? activityKpis = freezed,
    Object? meetingKpisStatus = null,
    Object? meetingKpis = freezed,
    Object? timeSheetKpisStatus = null,
    Object? timeSheetKpis = freezed,
    Object? month = freezed,
    Object? year = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            activityKpisStatus: null == activityKpisStatus
                ? _value.activityKpisStatus
                : activityKpisStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            activityKpis: freezed == activityKpis
                ? _value.activityKpis
                : activityKpis // ignore: cast_nullable_to_non_nullable
                      as ActivityMeetingKpiModel?,
            meetingKpisStatus: null == meetingKpisStatus
                ? _value.meetingKpisStatus
                : meetingKpisStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            meetingKpis: freezed == meetingKpis
                ? _value.meetingKpis
                : meetingKpis // ignore: cast_nullable_to_non_nullable
                      as ActivityMeetingKpiModel?,
            timeSheetKpisStatus: null == timeSheetKpisStatus
                ? _value.timeSheetKpisStatus
                : timeSheetKpisStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            timeSheetKpis: freezed == timeSheetKpis
                ? _value.timeSheetKpis
                : timeSheetKpis // ignore: cast_nullable_to_non_nullable
                      as TimeSheetKpiModel?,
            month: freezed == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as int?,
            year: freezed == year
                ? _value.year
                : year // ignore: cast_nullable_to_non_nullable
                      as int?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityMeetingKpiModelCopyWith<$Res>? get activityKpis {
    if (_value.activityKpis == null) {
      return null;
    }

    return $ActivityMeetingKpiModelCopyWith<$Res>(_value.activityKpis!, (
      value,
    ) {
      return _then(_value.copyWith(activityKpis: value) as $Val);
    });
  }

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityMeetingKpiModelCopyWith<$Res>? get meetingKpis {
    if (_value.meetingKpis == null) {
      return null;
    }

    return $ActivityMeetingKpiModelCopyWith<$Res>(_value.meetingKpis!, (value) {
      return _then(_value.copyWith(meetingKpis: value) as $Val);
    });
  }

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TimeSheetKpiModelCopyWith<$Res>? get timeSheetKpis {
    if (_value.timeSheetKpis == null) {
      return null;
    }

    return $TimeSheetKpiModelCopyWith<$Res>(_value.timeSheetKpis!, (value) {
      return _then(_value.copyWith(timeSheetKpis: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$KpisStateImplCopyWith<$Res>
    implements $KpisStateCopyWith<$Res> {
  factory _$$KpisStateImplCopyWith(
    _$KpisStateImpl value,
    $Res Function(_$KpisStateImpl) then,
  ) = __$$KpisStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus activityKpisStatus,
    ActivityMeetingKpiModel? activityKpis,
    RequestStatus meetingKpisStatus,
    ActivityMeetingKpiModel? meetingKpis,
    RequestStatus timeSheetKpisStatus,
    TimeSheetKpiModel? timeSheetKpis,
    int? month,
    int? year,
    String? error,
  });

  @override
  $ActivityMeetingKpiModelCopyWith<$Res>? get activityKpis;
  @override
  $ActivityMeetingKpiModelCopyWith<$Res>? get meetingKpis;
  @override
  $TimeSheetKpiModelCopyWith<$Res>? get timeSheetKpis;
}

/// @nodoc
class __$$KpisStateImplCopyWithImpl<$Res>
    extends _$KpisStateCopyWithImpl<$Res, _$KpisStateImpl>
    implements _$$KpisStateImplCopyWith<$Res> {
  __$$KpisStateImplCopyWithImpl(
    _$KpisStateImpl _value,
    $Res Function(_$KpisStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityKpisStatus = null,
    Object? activityKpis = freezed,
    Object? meetingKpisStatus = null,
    Object? meetingKpis = freezed,
    Object? timeSheetKpisStatus = null,
    Object? timeSheetKpis = freezed,
    Object? month = freezed,
    Object? year = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$KpisStateImpl(
        activityKpisStatus: null == activityKpisStatus
            ? _value.activityKpisStatus
            : activityKpisStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        activityKpis: freezed == activityKpis
            ? _value.activityKpis
            : activityKpis // ignore: cast_nullable_to_non_nullable
                  as ActivityMeetingKpiModel?,
        meetingKpisStatus: null == meetingKpisStatus
            ? _value.meetingKpisStatus
            : meetingKpisStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        meetingKpis: freezed == meetingKpis
            ? _value.meetingKpis
            : meetingKpis // ignore: cast_nullable_to_non_nullable
                  as ActivityMeetingKpiModel?,
        timeSheetKpisStatus: null == timeSheetKpisStatus
            ? _value.timeSheetKpisStatus
            : timeSheetKpisStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        timeSheetKpis: freezed == timeSheetKpis
            ? _value.timeSheetKpis
            : timeSheetKpis // ignore: cast_nullable_to_non_nullable
                  as TimeSheetKpiModel?,
        month: freezed == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as int?,
        year: freezed == year
            ? _value.year
            : year // ignore: cast_nullable_to_non_nullable
                  as int?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$KpisStateImpl extends _KpisState {
  const _$KpisStateImpl({
    this.activityKpisStatus = RequestStatus.initial,
    this.activityKpis,
    this.meetingKpisStatus = RequestStatus.initial,
    this.meetingKpis,
    this.timeSheetKpisStatus = RequestStatus.initial,
    this.timeSheetKpis,
    this.month,
    this.year,
    this.error,
  }) : super._();

  @override
  @JsonKey()
  final RequestStatus activityKpisStatus;
  @override
  final ActivityMeetingKpiModel? activityKpis;
  @override
  @JsonKey()
  final RequestStatus meetingKpisStatus;
  @override
  final ActivityMeetingKpiModel? meetingKpis;
  @override
  @JsonKey()
  final RequestStatus timeSheetKpisStatus;
  @override
  final TimeSheetKpiModel? timeSheetKpis;
  @override
  final int? month;
  @override
  final int? year;
  // ========================================
  @override
  final String? error;

  @override
  String toString() {
    return 'KpisState(activityKpisStatus: $activityKpisStatus, activityKpis: $activityKpis, meetingKpisStatus: $meetingKpisStatus, meetingKpis: $meetingKpis, timeSheetKpisStatus: $timeSheetKpisStatus, timeSheetKpis: $timeSheetKpis, month: $month, year: $year, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KpisStateImpl &&
            (identical(other.activityKpisStatus, activityKpisStatus) ||
                other.activityKpisStatus == activityKpisStatus) &&
            (identical(other.activityKpis, activityKpis) ||
                other.activityKpis == activityKpis) &&
            (identical(other.meetingKpisStatus, meetingKpisStatus) ||
                other.meetingKpisStatus == meetingKpisStatus) &&
            (identical(other.meetingKpis, meetingKpis) ||
                other.meetingKpis == meetingKpis) &&
            (identical(other.timeSheetKpisStatus, timeSheetKpisStatus) ||
                other.timeSheetKpisStatus == timeSheetKpisStatus) &&
            (identical(other.timeSheetKpis, timeSheetKpis) ||
                other.timeSheetKpis == timeSheetKpis) &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.year, year) || other.year == year) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    activityKpisStatus,
    activityKpis,
    meetingKpisStatus,
    meetingKpis,
    timeSheetKpisStatus,
    timeSheetKpis,
    month,
    year,
    error,
  );

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KpisStateImplCopyWith<_$KpisStateImpl> get copyWith =>
      __$$KpisStateImplCopyWithImpl<_$KpisStateImpl>(this, _$identity);
}

abstract class _KpisState extends KpisState {
  const factory _KpisState({
    final RequestStatus activityKpisStatus,
    final ActivityMeetingKpiModel? activityKpis,
    final RequestStatus meetingKpisStatus,
    final ActivityMeetingKpiModel? meetingKpis,
    final RequestStatus timeSheetKpisStatus,
    final TimeSheetKpiModel? timeSheetKpis,
    final int? month,
    final int? year,
    final String? error,
  }) = _$KpisStateImpl;
  const _KpisState._() : super._();

  @override
  RequestStatus get activityKpisStatus;
  @override
  ActivityMeetingKpiModel? get activityKpis;
  @override
  RequestStatus get meetingKpisStatus;
  @override
  ActivityMeetingKpiModel? get meetingKpis;
  @override
  RequestStatus get timeSheetKpisStatus;
  @override
  TimeSheetKpiModel? get timeSheetKpis;
  @override
  int? get month;
  @override
  int? get year; // ========================================
  @override
  String? get error;

  /// Create a copy of KpisState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KpisStateImplCopyWith<_$KpisStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
