// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assignee_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AssigneeModel _$AssigneeModelFromJson(Map<String, dynamic> json) {
  return _AssigneeModel.fromJson(json);
}

/// @nodoc
mixin _$AssigneeModel {
  @JsonKey(name: 'userId')
  int? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'firstName')
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastName')
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'userName')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'fullName')
  String? get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'lowerFullName')
  String? get lowerFullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'managerId')
  int? get managerId => throw _privateConstructorUsedError; // 👇 Local UI-only field
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isSelect => throw _privateConstructorUsedError;

  /// Serializes this AssigneeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssigneeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssigneeModelCopyWith<AssigneeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssigneeModelCopyWith<$Res> {
  factory $AssigneeModelCopyWith(
    AssigneeModel value,
    $Res Function(AssigneeModel) then,
  ) = _$AssigneeModelCopyWithImpl<$Res, AssigneeModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'lastName') String? lastName,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(name: 'lowerFullName') String? lowerFullName,
    @JsonKey(name: 'managerId') int? managerId,
    @JsonKey(includeFromJson: false, includeToJson: false) bool isSelect,
  });
}

/// @nodoc
class _$AssigneeModelCopyWithImpl<$Res, $Val extends AssigneeModel>
    implements $AssigneeModelCopyWith<$Res> {
  _$AssigneeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssigneeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? userName = freezed,
    Object? fullName = freezed,
    Object? lowerFullName = freezed,
    Object? managerId = freezed,
    Object? isSelect = null,
  }) {
    return _then(
      _value.copyWith(
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int?,
            firstName: freezed == firstName
                ? _value.firstName
                : firstName // ignore: cast_nullable_to_non_nullable
                      as String?,
            lastName: freezed == lastName
                ? _value.lastName
                : lastName // ignore: cast_nullable_to_non_nullable
                      as String?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            fullName: freezed == fullName
                ? _value.fullName
                : fullName // ignore: cast_nullable_to_non_nullable
                      as String?,
            lowerFullName: freezed == lowerFullName
                ? _value.lowerFullName
                : lowerFullName // ignore: cast_nullable_to_non_nullable
                      as String?,
            managerId: freezed == managerId
                ? _value.managerId
                : managerId // ignore: cast_nullable_to_non_nullable
                      as int?,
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
abstract class _$$AssigneeModelImplCopyWith<$Res>
    implements $AssigneeModelCopyWith<$Res> {
  factory _$$AssigneeModelImplCopyWith(
    _$AssigneeModelImpl value,
    $Res Function(_$AssigneeModelImpl) then,
  ) = __$$AssigneeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'firstName') String? firstName,
    @JsonKey(name: 'lastName') String? lastName,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'fullName') String? fullName,
    @JsonKey(name: 'lowerFullName') String? lowerFullName,
    @JsonKey(name: 'managerId') int? managerId,
    @JsonKey(includeFromJson: false, includeToJson: false) bool isSelect,
  });
}

/// @nodoc
class __$$AssigneeModelImplCopyWithImpl<$Res>
    extends _$AssigneeModelCopyWithImpl<$Res, _$AssigneeModelImpl>
    implements _$$AssigneeModelImplCopyWith<$Res> {
  __$$AssigneeModelImplCopyWithImpl(
    _$AssigneeModelImpl _value,
    $Res Function(_$AssigneeModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssigneeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? userName = freezed,
    Object? fullName = freezed,
    Object? lowerFullName = freezed,
    Object? managerId = freezed,
    Object? isSelect = null,
  }) {
    return _then(
      _$AssigneeModelImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int?,
        firstName: freezed == firstName
            ? _value.firstName
            : firstName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lastName: freezed == lastName
            ? _value.lastName
            : lastName // ignore: cast_nullable_to_non_nullable
                  as String?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        fullName: freezed == fullName
            ? _value.fullName
            : fullName // ignore: cast_nullable_to_non_nullable
                  as String?,
        lowerFullName: freezed == lowerFullName
            ? _value.lowerFullName
            : lowerFullName // ignore: cast_nullable_to_non_nullable
                  as String?,
        managerId: freezed == managerId
            ? _value.managerId
            : managerId // ignore: cast_nullable_to_non_nullable
                  as int?,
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
class _$AssigneeModelImpl
    with DiagnosticableTreeMixin
    implements _AssigneeModel {
  const _$AssigneeModelImpl({
    @JsonKey(name: 'userId') this.userId,
    @JsonKey(name: 'firstName') this.firstName,
    @JsonKey(name: 'lastName') this.lastName,
    @JsonKey(name: 'userName') this.userName,
    @JsonKey(name: 'fullName') this.fullName,
    @JsonKey(name: 'lowerFullName') this.lowerFullName,
    @JsonKey(name: 'managerId') this.managerId,
    @JsonKey(includeFromJson: false, includeToJson: false)
    this.isSelect = false,
  });

  factory _$AssigneeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssigneeModelImplFromJson(json);

  @override
  @JsonKey(name: 'userId')
  final int? userId;
  @override
  @JsonKey(name: 'firstName')
  final String? firstName;
  @override
  @JsonKey(name: 'lastName')
  final String? lastName;
  @override
  @JsonKey(name: 'userName')
  final String? userName;
  @override
  @JsonKey(name: 'fullName')
  final String? fullName;
  @override
  @JsonKey(name: 'lowerFullName')
  final String? lowerFullName;
  @override
  @JsonKey(name: 'managerId')
  final int? managerId;
  // 👇 Local UI-only field
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  final bool isSelect;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AssigneeModel(userId: $userId, firstName: $firstName, lastName: $lastName, userName: $userName, fullName: $fullName, lowerFullName: $lowerFullName, managerId: $managerId, isSelect: $isSelect)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AssigneeModel'))
      ..add(DiagnosticsProperty('userId', userId))
      ..add(DiagnosticsProperty('firstName', firstName))
      ..add(DiagnosticsProperty('lastName', lastName))
      ..add(DiagnosticsProperty('userName', userName))
      ..add(DiagnosticsProperty('fullName', fullName))
      ..add(DiagnosticsProperty('lowerFullName', lowerFullName))
      ..add(DiagnosticsProperty('managerId', managerId))
      ..add(DiagnosticsProperty('isSelect', isSelect));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssigneeModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.lowerFullName, lowerFullName) ||
                other.lowerFullName == lowerFullName) &&
            (identical(other.managerId, managerId) ||
                other.managerId == managerId) &&
            (identical(other.isSelect, isSelect) ||
                other.isSelect == isSelect));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    firstName,
    lastName,
    userName,
    fullName,
    lowerFullName,
    managerId,
    isSelect,
  );

  /// Create a copy of AssigneeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssigneeModelImplCopyWith<_$AssigneeModelImpl> get copyWith =>
      __$$AssigneeModelImplCopyWithImpl<_$AssigneeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AssigneeModelImplToJson(this);
  }
}

abstract class _AssigneeModel implements AssigneeModel {
  const factory _AssigneeModel({
    @JsonKey(name: 'userId') final int? userId,
    @JsonKey(name: 'firstName') final String? firstName,
    @JsonKey(name: 'lastName') final String? lastName,
    @JsonKey(name: 'userName') final String? userName,
    @JsonKey(name: 'fullName') final String? fullName,
    @JsonKey(name: 'lowerFullName') final String? lowerFullName,
    @JsonKey(name: 'managerId') final int? managerId,
    @JsonKey(includeFromJson: false, includeToJson: false) final bool isSelect,
  }) = _$AssigneeModelImpl;

  factory _AssigneeModel.fromJson(Map<String, dynamic> json) =
      _$AssigneeModelImpl.fromJson;

  @override
  @JsonKey(name: 'userId')
  int? get userId;
  @override
  @JsonKey(name: 'firstName')
  String? get firstName;
  @override
  @JsonKey(name: 'lastName')
  String? get lastName;
  @override
  @JsonKey(name: 'userName')
  String? get userName;
  @override
  @JsonKey(name: 'fullName')
  String? get fullName;
  @override
  @JsonKey(name: 'lowerFullName')
  String? get lowerFullName;
  @override
  @JsonKey(name: 'managerId')
  int? get managerId; // 👇 Local UI-only field
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  bool get isSelect;

  /// Create a copy of AssigneeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssigneeModelImplCopyWith<_$AssigneeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
