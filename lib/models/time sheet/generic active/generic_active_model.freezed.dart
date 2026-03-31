// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generic_active_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GenericActiveModel _$GenericActiveModelFromJson(Map<String, dynamic> json) {
  return _GenericActiveModel.fromJson(json);
}

/// @nodoc
mixin _$GenericActiveModel {
  @JsonKey(name: 'timeActivityId')
  int? get timeActivityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'timeActivityName')
  String? get timeActivityName => throw _privateConstructorUsedError;
  @JsonKey(name: 'timeActivityDesc')
  String? get timeActivityDesc => throw _privateConstructorUsedError;
  @JsonKey(name: 'isActive')
  String? get isActive => throw _privateConstructorUsedError;

  /// Serializes this GenericActiveModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenericActiveModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenericActiveModelCopyWith<GenericActiveModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenericActiveModelCopyWith<$Res> {
  factory $GenericActiveModelCopyWith(
    GenericActiveModel value,
    $Res Function(GenericActiveModel) then,
  ) = _$GenericActiveModelCopyWithImpl<$Res, GenericActiveModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'timeActivityId') int? timeActivityId,
    @JsonKey(name: 'timeActivityName') String? timeActivityName,
    @JsonKey(name: 'timeActivityDesc') String? timeActivityDesc,
    @JsonKey(name: 'isActive') String? isActive,
  });
}

/// @nodoc
class _$GenericActiveModelCopyWithImpl<$Res, $Val extends GenericActiveModel>
    implements $GenericActiveModelCopyWith<$Res> {
  _$GenericActiveModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenericActiveModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timeActivityId = freezed,
    Object? timeActivityName = freezed,
    Object? timeActivityDesc = freezed,
    Object? isActive = freezed,
  }) {
    return _then(
      _value.copyWith(
            timeActivityId: freezed == timeActivityId
                ? _value.timeActivityId
                : timeActivityId // ignore: cast_nullable_to_non_nullable
                      as int?,
            timeActivityName: freezed == timeActivityName
                ? _value.timeActivityName
                : timeActivityName // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeActivityDesc: freezed == timeActivityDesc
                ? _value.timeActivityDesc
                : timeActivityDesc // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: freezed == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GenericActiveModelImplCopyWith<$Res>
    implements $GenericActiveModelCopyWith<$Res> {
  factory _$$GenericActiveModelImplCopyWith(
    _$GenericActiveModelImpl value,
    $Res Function(_$GenericActiveModelImpl) then,
  ) = __$$GenericActiveModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'timeActivityId') int? timeActivityId,
    @JsonKey(name: 'timeActivityName') String? timeActivityName,
    @JsonKey(name: 'timeActivityDesc') String? timeActivityDesc,
    @JsonKey(name: 'isActive') String? isActive,
  });
}

/// @nodoc
class __$$GenericActiveModelImplCopyWithImpl<$Res>
    extends _$GenericActiveModelCopyWithImpl<$Res, _$GenericActiveModelImpl>
    implements _$$GenericActiveModelImplCopyWith<$Res> {
  __$$GenericActiveModelImplCopyWithImpl(
    _$GenericActiveModelImpl _value,
    $Res Function(_$GenericActiveModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenericActiveModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? timeActivityId = freezed,
    Object? timeActivityName = freezed,
    Object? timeActivityDesc = freezed,
    Object? isActive = freezed,
  }) {
    return _then(
      _$GenericActiveModelImpl(
        timeActivityId: freezed == timeActivityId
            ? _value.timeActivityId
            : timeActivityId // ignore: cast_nullable_to_non_nullable
                  as int?,
        timeActivityName: freezed == timeActivityName
            ? _value.timeActivityName
            : timeActivityName // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeActivityDesc: freezed == timeActivityDesc
            ? _value.timeActivityDesc
            : timeActivityDesc // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: freezed == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$GenericActiveModelImpl
    with DiagnosticableTreeMixin
    implements _GenericActiveModel {
  const _$GenericActiveModelImpl({
    @JsonKey(name: 'timeActivityId') this.timeActivityId,
    @JsonKey(name: 'timeActivityName') this.timeActivityName,
    @JsonKey(name: 'timeActivityDesc') this.timeActivityDesc,
    @JsonKey(name: 'isActive') this.isActive,
  });

  factory _$GenericActiveModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenericActiveModelImplFromJson(json);

  @override
  @JsonKey(name: 'timeActivityId')
  final int? timeActivityId;
  @override
  @JsonKey(name: 'timeActivityName')
  final String? timeActivityName;
  @override
  @JsonKey(name: 'timeActivityDesc')
  final String? timeActivityDesc;
  @override
  @JsonKey(name: 'isActive')
  final String? isActive;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'GenericActiveModel(timeActivityId: $timeActivityId, timeActivityName: $timeActivityName, timeActivityDesc: $timeActivityDesc, isActive: $isActive)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'GenericActiveModel'))
      ..add(DiagnosticsProperty('timeActivityId', timeActivityId))
      ..add(DiagnosticsProperty('timeActivityName', timeActivityName))
      ..add(DiagnosticsProperty('timeActivityDesc', timeActivityDesc))
      ..add(DiagnosticsProperty('isActive', isActive));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenericActiveModelImpl &&
            (identical(other.timeActivityId, timeActivityId) ||
                other.timeActivityId == timeActivityId) &&
            (identical(other.timeActivityName, timeActivityName) ||
                other.timeActivityName == timeActivityName) &&
            (identical(other.timeActivityDesc, timeActivityDesc) ||
                other.timeActivityDesc == timeActivityDesc) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    timeActivityId,
    timeActivityName,
    timeActivityDesc,
    isActive,
  );

  /// Create a copy of GenericActiveModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenericActiveModelImplCopyWith<_$GenericActiveModelImpl> get copyWith =>
      __$$GenericActiveModelImplCopyWithImpl<_$GenericActiveModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GenericActiveModelImplToJson(this);
  }
}

abstract class _GenericActiveModel implements GenericActiveModel {
  const factory _GenericActiveModel({
    @JsonKey(name: 'timeActivityId') final int? timeActivityId,
    @JsonKey(name: 'timeActivityName') final String? timeActivityName,
    @JsonKey(name: 'timeActivityDesc') final String? timeActivityDesc,
    @JsonKey(name: 'isActive') final String? isActive,
  }) = _$GenericActiveModelImpl;

  factory _GenericActiveModel.fromJson(Map<String, dynamic> json) =
      _$GenericActiveModelImpl.fromJson;

  @override
  @JsonKey(name: 'timeActivityId')
  int? get timeActivityId;
  @override
  @JsonKey(name: 'timeActivityName')
  String? get timeActivityName;
  @override
  @JsonKey(name: 'timeActivityDesc')
  String? get timeActivityDesc;
  @override
  @JsonKey(name: 'isActive')
  String? get isActive;

  /// Create a copy of GenericActiveModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenericActiveModelImplCopyWith<_$GenericActiveModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
