// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'agenda_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AgendaModel _$AgendaModelFromJson(Map<String, dynamic> json) {
  return _AgendaModel.fromJson(json);
}

/// @nodoc
mixin _$AgendaModel {
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'action')
  String? get action => throw _privateConstructorUsedError;
  @JsonKey(name: 'assignee')
  String? get assignee => throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingId')
  int? get meetingId => throw _privateConstructorUsedError;

  /// Serializes this AgendaModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AgendaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AgendaModelCopyWith<AgendaModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AgendaModelCopyWith<$Res> {
  factory $AgendaModelCopyWith(
    AgendaModel value,
    $Res Function(AgendaModel) then,
  ) = _$AgendaModelCopyWithImpl<$Res, AgendaModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'action') String? action,
    @JsonKey(name: 'assignee') String? assignee,
    @JsonKey(name: 'meetingId') int? meetingId,
  });
}

/// @nodoc
class _$AgendaModelCopyWithImpl<$Res, $Val extends AgendaModel>
    implements $AgendaModelCopyWith<$Res> {
  _$AgendaModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AgendaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? action = freezed,
    Object? assignee = freezed,
    Object? meetingId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            action: freezed == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignee: freezed == assignee
                ? _value.assignee
                : assignee // ignore: cast_nullable_to_non_nullable
                      as String?,
            meetingId: freezed == meetingId
                ? _value.meetingId
                : meetingId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AgendaModelImplCopyWith<$Res>
    implements $AgendaModelCopyWith<$Res> {
  factory _$$AgendaModelImplCopyWith(
    _$AgendaModelImpl value,
    $Res Function(_$AgendaModelImpl) then,
  ) = __$$AgendaModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'action') String? action,
    @JsonKey(name: 'assignee') String? assignee,
    @JsonKey(name: 'meetingId') int? meetingId,
  });
}

/// @nodoc
class __$$AgendaModelImplCopyWithImpl<$Res>
    extends _$AgendaModelCopyWithImpl<$Res, _$AgendaModelImpl>
    implements _$$AgendaModelImplCopyWith<$Res> {
  __$$AgendaModelImplCopyWithImpl(
    _$AgendaModelImpl _value,
    $Res Function(_$AgendaModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AgendaModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? action = freezed,
    Object? assignee = freezed,
    Object? meetingId = freezed,
  }) {
    return _then(
      _$AgendaModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        action: freezed == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignee: freezed == assignee
            ? _value.assignee
            : assignee // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingId: freezed == meetingId
            ? _value.meetingId
            : meetingId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$AgendaModelImpl with DiagnosticableTreeMixin implements _AgendaModel {
  const _$AgendaModelImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'action') this.action,
    @JsonKey(name: 'assignee') this.assignee,
    @JsonKey(name: 'meetingId') this.meetingId,
  });

  factory _$AgendaModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AgendaModelImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'action')
  final String? action;
  @override
  @JsonKey(name: 'assignee')
  final String? assignee;
  @override
  @JsonKey(name: 'meetingId')
  final int? meetingId;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AgendaModel(id: $id, action: $action, assignee: $assignee, meetingId: $meetingId)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AgendaModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('action', action))
      ..add(DiagnosticsProperty('assignee', assignee))
      ..add(DiagnosticsProperty('meetingId', meetingId));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AgendaModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.assignee, assignee) ||
                other.assignee == assignee) &&
            (identical(other.meetingId, meetingId) ||
                other.meetingId == meetingId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, action, assignee, meetingId);

  /// Create a copy of AgendaModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AgendaModelImplCopyWith<_$AgendaModelImpl> get copyWith =>
      __$$AgendaModelImplCopyWithImpl<_$AgendaModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AgendaModelImplToJson(this);
  }
}

abstract class _AgendaModel implements AgendaModel {
  const factory _AgendaModel({
    @JsonKey(name: 'id') final int? id,
    @JsonKey(name: 'action') final String? action,
    @JsonKey(name: 'assignee') final String? assignee,
    @JsonKey(name: 'meetingId') final int? meetingId,
  }) = _$AgendaModelImpl;

  factory _AgendaModel.fromJson(Map<String, dynamic> json) =
      _$AgendaModelImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'action')
  String? get action;
  @override
  @JsonKey(name: 'assignee')
  String? get assignee;
  @override
  @JsonKey(name: 'meetingId')
  int? get meetingId;

  /// Create a copy of AgendaModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AgendaModelImplCopyWith<_$AgendaModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
