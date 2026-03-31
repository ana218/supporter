// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'projects_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ProjectsModel _$ProjectsModelFromJson(Map<String, dynamic> json) {
  return _ProjectsModel.fromJson(json);
}

/// @nodoc
mixin _$ProjectsModel {
  @JsonKey(name: 'activityId')
  int? get activityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'subject')
  String? get subject => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;

  /// Serializes this ProjectsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ProjectsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProjectsModelCopyWith<ProjectsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProjectsModelCopyWith<$Res> {
  factory $ProjectsModelCopyWith(
    ProjectsModel value,
    $Res Function(ProjectsModel) then,
  ) = _$ProjectsModelCopyWithImpl<$Res, ProjectsModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'status') String? status,
  });
}

/// @nodoc
class _$ProjectsModelCopyWithImpl<$Res, $Val extends ProjectsModel>
    implements $ProjectsModelCopyWith<$Res> {
  _$ProjectsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProjectsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = freezed,
    Object? subject = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _value.copyWith(
            activityId: freezed == activityId
                ? _value.activityId
                : activityId // ignore: cast_nullable_to_non_nullable
                      as int?,
            subject: freezed == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ProjectsModelImplCopyWith<$Res>
    implements $ProjectsModelCopyWith<$Res> {
  factory _$$ProjectsModelImplCopyWith(
    _$ProjectsModelImpl value,
    $Res Function(_$ProjectsModelImpl) then,
  ) = __$$ProjectsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'status') String? status,
  });
}

/// @nodoc
class __$$ProjectsModelImplCopyWithImpl<$Res>
    extends _$ProjectsModelCopyWithImpl<$Res, _$ProjectsModelImpl>
    implements _$$ProjectsModelImplCopyWith<$Res> {
  __$$ProjectsModelImplCopyWithImpl(
    _$ProjectsModelImpl _value,
    $Res Function(_$ProjectsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProjectsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = freezed,
    Object? subject = freezed,
    Object? status = freezed,
  }) {
    return _then(
      _$ProjectsModelImpl(
        activityId: freezed == activityId
            ? _value.activityId
            : activityId // ignore: cast_nullable_to_non_nullable
                  as int?,
        subject: freezed == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ProjectsModelImpl
    with DiagnosticableTreeMixin
    implements _ProjectsModel {
  const _$ProjectsModelImpl({
    @JsonKey(name: 'activityId') this.activityId,
    @JsonKey(name: 'subject') this.subject,
    @JsonKey(name: 'status') this.status,
  });

  factory _$ProjectsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProjectsModelImplFromJson(json);

  @override
  @JsonKey(name: 'activityId')
  final int? activityId;
  @override
  @JsonKey(name: 'subject')
  final String? subject;
  @override
  @JsonKey(name: 'status')
  final String? status;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ProjectsModel(activityId: $activityId, subject: $subject, status: $status)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ProjectsModel'))
      ..add(DiagnosticsProperty('activityId', activityId))
      ..add(DiagnosticsProperty('subject', subject))
      ..add(DiagnosticsProperty('status', status));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProjectsModelImpl &&
            (identical(other.activityId, activityId) ||
                other.activityId == activityId) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, activityId, subject, status);

  /// Create a copy of ProjectsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProjectsModelImplCopyWith<_$ProjectsModelImpl> get copyWith =>
      __$$ProjectsModelImplCopyWithImpl<_$ProjectsModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProjectsModelImplToJson(this);
  }
}

abstract class _ProjectsModel implements ProjectsModel {
  const factory _ProjectsModel({
    @JsonKey(name: 'activityId') final int? activityId,
    @JsonKey(name: 'subject') final String? subject,
    @JsonKey(name: 'status') final String? status,
  }) = _$ProjectsModelImpl;

  factory _ProjectsModel.fromJson(Map<String, dynamic> json) =
      _$ProjectsModelImpl.fromJson;

  @override
  @JsonKey(name: 'activityId')
  int? get activityId;
  @override
  @JsonKey(name: 'subject')
  String? get subject;
  @override
  @JsonKey(name: 'status')
  String? get status;

  /// Create a copy of ProjectsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProjectsModelImplCopyWith<_$ProjectsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
