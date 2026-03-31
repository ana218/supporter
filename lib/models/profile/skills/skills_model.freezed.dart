// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'skills_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SkillsModel _$SkillsModelFromJson(Map<String, dynamic> json) {
  return _SkillsModel.fromJson(json);
}

/// @nodoc
mixin _$SkillsModel {
  @JsonKey(name: 'skillId')
  int? get skillId => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillName')
  String? get skillName => throw _privateConstructorUsedError;

  /// Serializes this SkillsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SkillsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SkillsModelCopyWith<SkillsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SkillsModelCopyWith<$Res> {
  factory $SkillsModelCopyWith(
    SkillsModel value,
    $Res Function(SkillsModel) then,
  ) = _$SkillsModelCopyWithImpl<$Res, SkillsModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
  });
}

/// @nodoc
class _$SkillsModelCopyWithImpl<$Res, $Val extends SkillsModel>
    implements $SkillsModelCopyWith<$Res> {
  _$SkillsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SkillsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? skillId = freezed, Object? skillName = freezed}) {
    return _then(
      _value.copyWith(
            skillId: freezed == skillId
                ? _value.skillId
                : skillId // ignore: cast_nullable_to_non_nullable
                      as int?,
            skillName: freezed == skillName
                ? _value.skillName
                : skillName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SkillsModelImplCopyWith<$Res>
    implements $SkillsModelCopyWith<$Res> {
  factory _$$SkillsModelImplCopyWith(
    _$SkillsModelImpl value,
    $Res Function(_$SkillsModelImpl) then,
  ) = __$$SkillsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
  });
}

/// @nodoc
class __$$SkillsModelImplCopyWithImpl<$Res>
    extends _$SkillsModelCopyWithImpl<$Res, _$SkillsModelImpl>
    implements _$$SkillsModelImplCopyWith<$Res> {
  __$$SkillsModelImplCopyWithImpl(
    _$SkillsModelImpl _value,
    $Res Function(_$SkillsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SkillsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? skillId = freezed, Object? skillName = freezed}) {
    return _then(
      _$SkillsModelImpl(
        skillId: freezed == skillId
            ? _value.skillId
            : skillId // ignore: cast_nullable_to_non_nullable
                  as int?,
        skillName: freezed == skillName
            ? _value.skillName
            : skillName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SkillsModelImpl with DiagnosticableTreeMixin implements _SkillsModel {
  const _$SkillsModelImpl({
    @JsonKey(name: 'skillId') this.skillId,
    @JsonKey(name: 'skillName') this.skillName,
  });

  factory _$SkillsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SkillsModelImplFromJson(json);

  @override
  @JsonKey(name: 'skillId')
  final int? skillId;
  @override
  @JsonKey(name: 'skillName')
  final String? skillName;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SkillsModel(skillId: $skillId, skillName: $skillName)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SkillsModel'))
      ..add(DiagnosticsProperty('skillId', skillId))
      ..add(DiagnosticsProperty('skillName', skillName));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SkillsModelImpl &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, skillId, skillName);

  /// Create a copy of SkillsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SkillsModelImplCopyWith<_$SkillsModelImpl> get copyWith =>
      __$$SkillsModelImplCopyWithImpl<_$SkillsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SkillsModelImplToJson(this);
  }
}

abstract class _SkillsModel implements SkillsModel {
  const factory _SkillsModel({
    @JsonKey(name: 'skillId') final int? skillId,
    @JsonKey(name: 'skillName') final String? skillName,
  }) = _$SkillsModelImpl;

  factory _SkillsModel.fromJson(Map<String, dynamic> json) =
      _$SkillsModelImpl.fromJson;

  @override
  @JsonKey(name: 'skillId')
  int? get skillId;
  @override
  @JsonKey(name: 'skillName')
  String? get skillName;

  /// Create a copy of SkillsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SkillsModelImplCopyWith<_$SkillsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
