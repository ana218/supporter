// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'initiatives_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

InitiativesModel _$InitiativesModelFromJson(Map<String, dynamic> json) {
  return _InitiativesModel.fromJson(json);
}

/// @nodoc
mixin _$InitiativesModel {
  @JsonKey(name: 'initiativeId')
  int? get initiativeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'initiativeName')
  String? get initiativeName => throw _privateConstructorUsedError;
  @JsonKey(name: 'initiativeEname')
  String? get initiativeEname => throw _privateConstructorUsedError;

  /// Serializes this InitiativesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InitiativesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InitiativesModelCopyWith<InitiativesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InitiativesModelCopyWith<$Res> {
  factory $InitiativesModelCopyWith(
    InitiativesModel value,
    $Res Function(InitiativesModel) then,
  ) = _$InitiativesModelCopyWithImpl<$Res, InitiativesModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'initiativeName') String? initiativeName,
    @JsonKey(name: 'initiativeEname') String? initiativeEname,
  });
}

/// @nodoc
class _$InitiativesModelCopyWithImpl<$Res, $Val extends InitiativesModel>
    implements $InitiativesModelCopyWith<$Res> {
  _$InitiativesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InitiativesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initiativeId = freezed,
    Object? initiativeName = freezed,
    Object? initiativeEname = freezed,
  }) {
    return _then(
      _value.copyWith(
            initiativeId: freezed == initiativeId
                ? _value.initiativeId
                : initiativeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            initiativeName: freezed == initiativeName
                ? _value.initiativeName
                : initiativeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            initiativeEname: freezed == initiativeEname
                ? _value.initiativeEname
                : initiativeEname // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InitiativesModelImplCopyWith<$Res>
    implements $InitiativesModelCopyWith<$Res> {
  factory _$$InitiativesModelImplCopyWith(
    _$InitiativesModelImpl value,
    $Res Function(_$InitiativesModelImpl) then,
  ) = __$$InitiativesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'initiativeName') String? initiativeName,
    @JsonKey(name: 'initiativeEname') String? initiativeEname,
  });
}

/// @nodoc
class __$$InitiativesModelImplCopyWithImpl<$Res>
    extends _$InitiativesModelCopyWithImpl<$Res, _$InitiativesModelImpl>
    implements _$$InitiativesModelImplCopyWith<$Res> {
  __$$InitiativesModelImplCopyWithImpl(
    _$InitiativesModelImpl _value,
    $Res Function(_$InitiativesModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InitiativesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initiativeId = freezed,
    Object? initiativeName = freezed,
    Object? initiativeEname = freezed,
  }) {
    return _then(
      _$InitiativesModelImpl(
        initiativeId: freezed == initiativeId
            ? _value.initiativeId
            : initiativeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        initiativeName: freezed == initiativeName
            ? _value.initiativeName
            : initiativeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        initiativeEname: freezed == initiativeEname
            ? _value.initiativeEname
            : initiativeEname // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$InitiativesModelImpl
    with DiagnosticableTreeMixin
    implements _InitiativesModel {
  const _$InitiativesModelImpl({
    @JsonKey(name: 'initiativeId') this.initiativeId,
    @JsonKey(name: 'initiativeName') this.initiativeName,
    @JsonKey(name: 'initiativeEname') this.initiativeEname,
  });

  factory _$InitiativesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$InitiativesModelImplFromJson(json);

  @override
  @JsonKey(name: 'initiativeId')
  final int? initiativeId;
  @override
  @JsonKey(name: 'initiativeName')
  final String? initiativeName;
  @override
  @JsonKey(name: 'initiativeEname')
  final String? initiativeEname;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'InitiativesModel(initiativeId: $initiativeId, initiativeName: $initiativeName, initiativeEname: $initiativeEname)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'InitiativesModel'))
      ..add(DiagnosticsProperty('initiativeId', initiativeId))
      ..add(DiagnosticsProperty('initiativeName', initiativeName))
      ..add(DiagnosticsProperty('initiativeEname', initiativeEname));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitiativesModelImpl &&
            (identical(other.initiativeId, initiativeId) ||
                other.initiativeId == initiativeId) &&
            (identical(other.initiativeName, initiativeName) ||
                other.initiativeName == initiativeName) &&
            (identical(other.initiativeEname, initiativeEname) ||
                other.initiativeEname == initiativeEname));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, initiativeId, initiativeName, initiativeEname);

  /// Create a copy of InitiativesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InitiativesModelImplCopyWith<_$InitiativesModelImpl> get copyWith =>
      __$$InitiativesModelImplCopyWithImpl<_$InitiativesModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$InitiativesModelImplToJson(this);
  }
}

abstract class _InitiativesModel implements InitiativesModel {
  const factory _InitiativesModel({
    @JsonKey(name: 'initiativeId') final int? initiativeId,
    @JsonKey(name: 'initiativeName') final String? initiativeName,
    @JsonKey(name: 'initiativeEname') final String? initiativeEname,
  }) = _$InitiativesModelImpl;

  factory _InitiativesModel.fromJson(Map<String, dynamic> json) =
      _$InitiativesModelImpl.fromJson;

  @override
  @JsonKey(name: 'initiativeId')
  int? get initiativeId;
  @override
  @JsonKey(name: 'initiativeName')
  String? get initiativeName;
  @override
  @JsonKey(name: 'initiativeEname')
  String? get initiativeEname;

  /// Create a copy of InitiativesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InitiativesModelImplCopyWith<_$InitiativesModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
