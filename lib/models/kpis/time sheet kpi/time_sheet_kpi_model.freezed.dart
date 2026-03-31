// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'time_sheet_kpi_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

TimeSheetKpiModel _$TimeSheetKpiModelFromJson(Map<String, dynamic> json) {
  return _TimeSheetKpiModel.fromJson(json);
}

/// @nodoc
mixin _$TimeSheetKpiModel {
  @JsonKey(name: 'approvedHours')
  double? get approvedHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'submissionHours')
  double? get submissionHours => throw _privateConstructorUsedError;
  @JsonKey(name: 'varianceHours')
  double? get varianceHours => throw _privateConstructorUsedError;

  /// Serializes this TimeSheetKpiModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeSheetKpiModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeSheetKpiModelCopyWith<TimeSheetKpiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeSheetKpiModelCopyWith<$Res> {
  factory $TimeSheetKpiModelCopyWith(
    TimeSheetKpiModel value,
    $Res Function(TimeSheetKpiModel) then,
  ) = _$TimeSheetKpiModelCopyWithImpl<$Res, TimeSheetKpiModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'approvedHours') double? approvedHours,
    @JsonKey(name: 'submissionHours') double? submissionHours,
    @JsonKey(name: 'varianceHours') double? varianceHours,
  });
}

/// @nodoc
class _$TimeSheetKpiModelCopyWithImpl<$Res, $Val extends TimeSheetKpiModel>
    implements $TimeSheetKpiModelCopyWith<$Res> {
  _$TimeSheetKpiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeSheetKpiModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approvedHours = freezed,
    Object? submissionHours = freezed,
    Object? varianceHours = freezed,
  }) {
    return _then(
      _value.copyWith(
            approvedHours: freezed == approvedHours
                ? _value.approvedHours
                : approvedHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            submissionHours: freezed == submissionHours
                ? _value.submissionHours
                : submissionHours // ignore: cast_nullable_to_non_nullable
                      as double?,
            varianceHours: freezed == varianceHours
                ? _value.varianceHours
                : varianceHours // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimeSheetKpiModelImplCopyWith<$Res>
    implements $TimeSheetKpiModelCopyWith<$Res> {
  factory _$$TimeSheetKpiModelImplCopyWith(
    _$TimeSheetKpiModelImpl value,
    $Res Function(_$TimeSheetKpiModelImpl) then,
  ) = __$$TimeSheetKpiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'approvedHours') double? approvedHours,
    @JsonKey(name: 'submissionHours') double? submissionHours,
    @JsonKey(name: 'varianceHours') double? varianceHours,
  });
}

/// @nodoc
class __$$TimeSheetKpiModelImplCopyWithImpl<$Res>
    extends _$TimeSheetKpiModelCopyWithImpl<$Res, _$TimeSheetKpiModelImpl>
    implements _$$TimeSheetKpiModelImplCopyWith<$Res> {
  __$$TimeSheetKpiModelImplCopyWithImpl(
    _$TimeSheetKpiModelImpl _value,
    $Res Function(_$TimeSheetKpiModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeSheetKpiModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? approvedHours = freezed,
    Object? submissionHours = freezed,
    Object? varianceHours = freezed,
  }) {
    return _then(
      _$TimeSheetKpiModelImpl(
        approvedHours: freezed == approvedHours
            ? _value.approvedHours
            : approvedHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        submissionHours: freezed == submissionHours
            ? _value.submissionHours
            : submissionHours // ignore: cast_nullable_to_non_nullable
                  as double?,
        varianceHours: freezed == varianceHours
            ? _value.varianceHours
            : varianceHours // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$TimeSheetKpiModelImpl
    with DiagnosticableTreeMixin
    implements _TimeSheetKpiModel {
  const _$TimeSheetKpiModelImpl({
    @JsonKey(name: 'approvedHours') this.approvedHours,
    @JsonKey(name: 'submissionHours') this.submissionHours,
    @JsonKey(name: 'varianceHours') this.varianceHours,
  });

  factory _$TimeSheetKpiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeSheetKpiModelImplFromJson(json);

  @override
  @JsonKey(name: 'approvedHours')
  final double? approvedHours;
  @override
  @JsonKey(name: 'submissionHours')
  final double? submissionHours;
  @override
  @JsonKey(name: 'varianceHours')
  final double? varianceHours;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'TimeSheetKpiModel(approvedHours: $approvedHours, submissionHours: $submissionHours, varianceHours: $varianceHours)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'TimeSheetKpiModel'))
      ..add(DiagnosticsProperty('approvedHours', approvedHours))
      ..add(DiagnosticsProperty('submissionHours', submissionHours))
      ..add(DiagnosticsProperty('varianceHours', varianceHours));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeSheetKpiModelImpl &&
            (identical(other.approvedHours, approvedHours) ||
                other.approvedHours == approvedHours) &&
            (identical(other.submissionHours, submissionHours) ||
                other.submissionHours == submissionHours) &&
            (identical(other.varianceHours, varianceHours) ||
                other.varianceHours == varianceHours));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, approvedHours, submissionHours, varianceHours);

  /// Create a copy of TimeSheetKpiModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeSheetKpiModelImplCopyWith<_$TimeSheetKpiModelImpl> get copyWith =>
      __$$TimeSheetKpiModelImplCopyWithImpl<_$TimeSheetKpiModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeSheetKpiModelImplToJson(this);
  }
}

abstract class _TimeSheetKpiModel implements TimeSheetKpiModel {
  const factory _TimeSheetKpiModel({
    @JsonKey(name: 'approvedHours') final double? approvedHours,
    @JsonKey(name: 'submissionHours') final double? submissionHours,
    @JsonKey(name: 'varianceHours') final double? varianceHours,
  }) = _$TimeSheetKpiModelImpl;

  factory _TimeSheetKpiModel.fromJson(Map<String, dynamic> json) =
      _$TimeSheetKpiModelImpl.fromJson;

  @override
  @JsonKey(name: 'approvedHours')
  double? get approvedHours;
  @override
  @JsonKey(name: 'submissionHours')
  double? get submissionHours;
  @override
  @JsonKey(name: 'varianceHours')
  double? get varianceHours;

  /// Create a copy of TimeSheetKpiModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeSheetKpiModelImplCopyWith<_$TimeSheetKpiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
