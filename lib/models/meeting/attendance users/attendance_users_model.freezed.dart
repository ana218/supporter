// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_users_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AttenUsersModel _$AttenUsersModelFromJson(Map<String, dynamic> json) {
  return _AttenUsersModel.fromJson(json);
}

/// @nodoc
mixin _$AttenUsersModel {
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingId')
  int? get meetingId => throw _privateConstructorUsedError;
  @JsonKey(name: 'userId')
  int? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'userName')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'notes')
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'firstName')
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'fullName')
  String? get fullName => throw _privateConstructorUsedError; // 👇 Local UI-only field
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isSelect => throw _privateConstructorUsedError;

  /// Serializes this AttenUsersModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttenUsersModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttenUsersModelCopyWith<AttenUsersModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttenUsersModelCopyWith<$Res> {
  factory $AttenUsersModelCopyWith(
    AttenUsersModel value,
    $Res Function(AttenUsersModel) then,
  ) = _$AttenUsersModelCopyWithImpl<$Res, AttenUsersModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'meetingId') int? meetingId,
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(includeFromJson: false, includeToJson: false) bool isSelect,
  });
}

/// @nodoc
class _$AttenUsersModelCopyWithImpl<$Res, $Val extends AttenUsersModel>
    implements $AttenUsersModelCopyWith<$Res> {
  _$AttenUsersModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttenUsersModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? meetingId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? notes = freezed,
    Object? firstName = freezed,
    Object? fullName = freezed,
    Object? isSelect = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            meetingId: freezed == meetingId
                ? _value.meetingId
                : meetingId // ignore: cast_nullable_to_non_nullable
                      as int?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            firstName: freezed == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fullName: freezed == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String?,
            isSelect: null == isSelect
                ? _value.isSelect
                : isSelect // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttenUsersModelImplCopyWith<$Res>
    implements $AttenUsersModelCopyWith<$Res> {
  factory _$$AttenUsersModelImplCopyWith(
    _$AttenUsersModelImpl value,
    $Res Function(_$AttenUsersModelImpl) then,
  ) = __$$AttenUsersModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'meetingId') int? meetingId,
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(includeFromJson: false, includeToJson: false) bool isSelect,
  });
}

/// @nodoc
class __$$AttenUsersModelImplCopyWithImpl<$Res>
    extends _$AttenUsersModelCopyWithImpl<$Res, _$AttenUsersModelImpl>
    implements _$$AttenUsersModelImplCopyWith<$Res> {
  __$$AttenUsersModelImplCopyWithImpl(
    _$AttenUsersModelImpl _value,
    $Res Function(_$AttenUsersModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttenUsersModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? meetingId = freezed,
    Object? userId = freezed,
    Object? userName = freezed,
    Object? notes = freezed,
    Object? firstName = freezed,
    Object? fullName = freezed,
    Object? isSelect = null,
  }) {
    return _then(
      _$AttenUsersModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        meetingId: freezed == meetingId
            ? _value.meetingId
            : meetingId // ignore: cast_nullable_to_non_nullable
                  as int?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        firstName: freezed == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fullName: freezed == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String?,
        isSelect: null == isSelect
            ? _value.isSelect
            : isSelect // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$AttenUsersModelImpl
    with DiagnosticableTreeMixin
    implements _AttenUsersModel {
  const _$AttenUsersModelImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'meetingId') this.meetingId,
    @JsonKey(name: 'userId') this.userId,
    @JsonKey(name: 'userName') this.userName,
    @JsonKey(name: 'notes') this.notes,
    @JsonKey(name: 'firstName') this.firstName,
    @JsonKey(name: 'fullName') this.fullName,
    @JsonKey(includeFromJson: false, includeToJson: false)
    this.isSelect = false,
  });

  factory _$AttenUsersModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttenUsersModelImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'meetingId')
  final int? meetingId;
  @override
  @JsonKey(name: 'userId')
  final int? userId;
  @override
  @JsonKey(name: 'userName')
  final String? userName;
  @override
  @JsonKey(name: 'notes')
  final String? notes;
  @override
  @JsonKey(name: 'firstName')
  final String? firstName;
  @override
  @JsonKey(name: 'fullName')
  final String? fullName;
  // 👇 Local UI-only field
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool isSelect;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AttenUsersModel(id: $id, meetingId: $meetingId, userId: $userId, userName: $userName, notes: $notes, firstName: $firstName, fullName: $fullName, isSelect: $isSelect)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AttenUsersModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('meetingId', meetingId))
      ..add(DiagnosticsProperty('userId', userId))
      ..add(DiagnosticsProperty('userName', userName))
      ..add(DiagnosticsProperty('notes', notes))
      ..add(DiagnosticsProperty('firstName', firstName))
      ..add(DiagnosticsProperty('fullName', fullName))
      ..add(DiagnosticsProperty('isSelect', isSelect));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttenUsersModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meetingId, meetingId) ||
                other.meetingId == meetingId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.isSelect, isSelect) ||
                other.isSelect == isSelect));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    meetingId,
    userId,
    userName,
    notes,
    firstName,
    fullName,
    isSelect,
  );

  /// Create a copy of AttenUsersModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttenUsersModelImplCopyWith<_$AttenUsersModelImpl> get copyWith =>
      __$$AttenUsersModelImplCopyWithImpl<_$AttenUsersModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AttenUsersModelImplToJson(this);
  }
}

abstract class _AttenUsersModel implements AttenUsersModel {
  const factory _AttenUsersModel({
    @JsonKey(name: 'id') final int? id,
    @JsonKey(name: 'meetingId') final int? meetingId,
    @JsonKey(name: 'userId') final int? userId,
    @JsonKey(name: 'userName') final String? userName,
    @JsonKey(name: 'notes') final String? notes,
    @JsonKey(name: 'firstName') final String? firstName,
    @JsonKey(name: 'fullName') final String? fullName,
    @JsonKey(includeFromJson: false, includeToJson: false) final bool isSelect,
  }) = _$AttenUsersModelImpl;

  factory _AttenUsersModel.fromJson(Map<String, dynamic> json) =
      _$AttenUsersModelImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'meetingId')
  int? get meetingId;
  @override
  @JsonKey(name: 'userId')
  int? get userId;
  @override
  @JsonKey(name: 'userName')
  String? get userName;
  @override
  @JsonKey(name: 'notes')
  String? get notes;
  @override
  @JsonKey(name: 'firstName')
  String? get firstName;
  @override
  @JsonKey(name: 'fullName')
  String? get fullName; // 👇 Local UI-only field
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isSelect;

  /// Create a copy of AttenUsersModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttenUsersModelImplCopyWith<_$AttenUsersModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
