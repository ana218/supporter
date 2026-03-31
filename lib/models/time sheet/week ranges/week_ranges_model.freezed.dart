// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'week_ranges_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WeekRangesModel _$WeekRangesModelFromJson(Map<String, dynamic> json) {
  return _WeekRangesModel.fromJson(json);
}

/// @nodoc
mixin _$WeekRangesModel {
  @JsonKey(name: 'weekStartDate')
  String? get weekStartDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'weekEndDate')
  String? get weekEndDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'yearWeekNo')
  String? get yearWeekNo => throw _privateConstructorUsedError;
  @JsonKey(name: 'display')
  String? get display => throw _privateConstructorUsedError;

  /// Serializes this WeekRangesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeekRangesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeekRangesModelCopyWith<WeekRangesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeekRangesModelCopyWith<$Res> {
  factory $WeekRangesModelCopyWith(
    WeekRangesModel value,
    $Res Function(WeekRangesModel) then,
  ) = _$WeekRangesModelCopyWithImpl<$Res, WeekRangesModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'weekStartDate') String? weekStartDate,
    @JsonKey(name: 'weekEndDate') String? weekEndDate,
    @JsonKey(name: 'yearWeekNo') String? yearWeekNo,
    @JsonKey(name: 'display') String? display,
  });
}

/// @nodoc
class _$WeekRangesModelCopyWithImpl<$Res, $Val extends WeekRangesModel>
    implements $WeekRangesModelCopyWith<$Res> {
  _$WeekRangesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeekRangesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekStartDate = freezed,
    Object? weekEndDate = freezed,
    Object? yearWeekNo = freezed,
    Object? display = freezed,
  }) {
    return _then(
      _value.copyWith(
            weekStartDate: freezed == weekStartDate
                ? _value.weekStartDate
                : weekStartDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            weekEndDate: freezed == weekEndDate
                ? _value.weekEndDate
                : weekEndDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            yearWeekNo: freezed == yearWeekNo
                ? _value.yearWeekNo
                : yearWeekNo // ignore: cast_nullable_to_non_nullable
                      as String?,
            display: freezed == display
                ? _value.display
                : display // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeekRangesModelImplCopyWith<$Res>
    implements $WeekRangesModelCopyWith<$Res> {
  factory _$$WeekRangesModelImplCopyWith(
    _$WeekRangesModelImpl value,
    $Res Function(_$WeekRangesModelImpl) then,
  ) = __$$WeekRangesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'weekStartDate') String? weekStartDate,
    @JsonKey(name: 'weekEndDate') String? weekEndDate,
    @JsonKey(name: 'yearWeekNo') String? yearWeekNo,
    @JsonKey(name: 'display') String? display,
  });
}

/// @nodoc
class __$$WeekRangesModelImplCopyWithImpl<$Res>
    extends _$WeekRangesModelCopyWithImpl<$Res, _$WeekRangesModelImpl>
    implements _$$WeekRangesModelImplCopyWith<$Res> {
  __$$WeekRangesModelImplCopyWithImpl(
    _$WeekRangesModelImpl _value,
    $Res Function(_$WeekRangesModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeekRangesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weekStartDate = freezed,
    Object? weekEndDate = freezed,
    Object? yearWeekNo = freezed,
    Object? display = freezed,
  }) {
    return _then(
      _$WeekRangesModelImpl(
        weekStartDate: freezed == weekStartDate
            ? _value.weekStartDate
            : weekStartDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        weekEndDate: freezed == weekEndDate
            ? _value.weekEndDate
            : weekEndDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        yearWeekNo: freezed == yearWeekNo
            ? _value.yearWeekNo
            : yearWeekNo // ignore: cast_nullable_to_non_nullable
                  as String?,
        display: freezed == display
            ? _value.display
            : display // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WeekRangesModelImpl
    with DiagnosticableTreeMixin
    implements _WeekRangesModel {
  const _$WeekRangesModelImpl({
    @JsonKey(name: 'weekStartDate') this.weekStartDate,
    @JsonKey(name: 'weekEndDate') this.weekEndDate,
    @JsonKey(name: 'yearWeekNo') this.yearWeekNo,
    @JsonKey(name: 'display') this.display,
  });

  factory _$WeekRangesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeekRangesModelImplFromJson(json);

  @override
  @JsonKey(name: 'weekStartDate')
  final String? weekStartDate;
  @override
  @JsonKey(name: 'weekEndDate')
  final String? weekEndDate;
  @override
  @JsonKey(name: 'yearWeekNo')
  final String? yearWeekNo;
  @override
  @JsonKey(name: 'display')
  final String? display;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'WeekRangesModel(weekStartDate: $weekStartDate, weekEndDate: $weekEndDate, yearWeekNo: $yearWeekNo, display: $display)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'WeekRangesModel'))
      ..add(DiagnosticsProperty('weekStartDate', weekStartDate))
      ..add(DiagnosticsProperty('weekEndDate', weekEndDate))
      ..add(DiagnosticsProperty('yearWeekNo', yearWeekNo))
      ..add(DiagnosticsProperty('display', display));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeekRangesModelImpl &&
            (identical(other.weekStartDate, weekStartDate) ||
                other.weekStartDate == weekStartDate) &&
            (identical(other.weekEndDate, weekEndDate) ||
                other.weekEndDate == weekEndDate) &&
            (identical(other.yearWeekNo, yearWeekNo) ||
                other.yearWeekNo == yearWeekNo) &&
            (identical(other.display, display) || other.display == display));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, weekStartDate, weekEndDate, yearWeekNo, display);

  /// Create a copy of WeekRangesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeekRangesModelImplCopyWith<_$WeekRangesModelImpl> get copyWith =>
      __$$WeekRangesModelImplCopyWithImpl<_$WeekRangesModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WeekRangesModelImplToJson(this);
  }
}

abstract class _WeekRangesModel implements WeekRangesModel {
  const factory _WeekRangesModel({
    @JsonKey(name: 'weekStartDate') final String? weekStartDate,
    @JsonKey(name: 'weekEndDate') final String? weekEndDate,
    @JsonKey(name: 'yearWeekNo') final String? yearWeekNo,
    @JsonKey(name: 'display') final String? display,
  }) = _$WeekRangesModelImpl;

  factory _WeekRangesModel.fromJson(Map<String, dynamic> json) =
      _$WeekRangesModelImpl.fromJson;

  @override
  @JsonKey(name: 'weekStartDate')
  String? get weekStartDate;
  @override
  @JsonKey(name: 'weekEndDate')
  String? get weekEndDate;
  @override
  @JsonKey(name: 'yearWeekNo')
  String? get yearWeekNo;
  @override
  @JsonKey(name: 'display')
  String? get display;

  /// Create a copy of WeekRangesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeekRangesModelImplCopyWith<_$WeekRangesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
