// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  @JsonKey(name: 'userId')
  int? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'managerId')
  int? get managerId => throw _privateConstructorUsedError;
  @JsonKey(name: 'isManager')
  String? get isManager => throw _privateConstructorUsedError;
  @JsonKey(name: 'title')
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'socToken')
  String? get socToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'lname')
  String? get lname => throw _privateConstructorUsedError;
  @JsonKey(name: 'fname')
  String? get fname => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'managerId') int? managerId,
    @JsonKey(name: 'isManager') String? isManager,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'socToken') String? socToken,
    @JsonKey(name: 'lname') String? lname,
    @JsonKey(name: 'fname') String? fname,
  });
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? managerId = freezed,
    Object? isManager = freezed,
    Object? title = freezed,
    Object? email = freezed,
    Object? socToken = freezed,
    Object? lname = freezed,
    Object? fname = freezed,
  }) {
    return _then(
      _value.copyWith(
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int?,
            managerId: freezed == managerId
                ? _value.managerId
                : managerId // ignore: cast_nullable_to_non_nullable
                      as int?,
            isManager: freezed == isManager
                ? _value.isManager
                : isManager // ignore: cast_nullable_to_non_nullable
                      as String?,
            title: freezed == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            socToken: freezed == socToken
                ? _value.socToken
                : socToken // ignore: cast_nullable_to_non_nullable
                      as String?,
            lname: freezed == lname
                ? _value.lname
                : lname // ignore: cast_nullable_to_non_nullable
                      as String?,
            fname: freezed == fname
                ? _value.fname
                : fname // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
    _$UserModelImpl value,
    $Res Function(_$UserModelImpl) then,
  ) = __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'userId') int? userId,
    @JsonKey(name: 'managerId') int? managerId,
    @JsonKey(name: 'isManager') String? isManager,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'email') String? email,
    @JsonKey(name: 'socToken') String? socToken,
    @JsonKey(name: 'lname') String? lname,
    @JsonKey(name: 'fname') String? fname,
  });
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
    _$UserModelImpl _value,
    $Res Function(_$UserModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? managerId = freezed,
    Object? isManager = freezed,
    Object? title = freezed,
    Object? email = freezed,
    Object? socToken = freezed,
    Object? lname = freezed,
    Object? fname = freezed,
  }) {
    return _then(
      _$UserModelImpl(
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int?,
        managerId: freezed == managerId
            ? _value.managerId
            : managerId // ignore: cast_nullable_to_non_nullable
                  as int?,
        isManager: freezed == isManager
            ? _value.isManager
            : isManager // ignore: cast_nullable_to_non_nullable
                  as String?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        socToken: freezed == socToken
            ? _value.socToken
            : socToken // ignore: cast_nullable_to_non_nullable
                  as String?,
        lname: freezed == lname
            ? _value.lname
            : lname // ignore: cast_nullable_to_non_nullable
                  as String?,
        fname: freezed == fname
            ? _value.fname
            : fname // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$UserModelImpl with DiagnosticableTreeMixin implements _UserModel {
  const _$UserModelImpl({
    @JsonKey(name: 'userId') this.userId,
    @JsonKey(name: 'managerId') this.managerId,
    @JsonKey(name: 'isManager') this.isManager,
    @JsonKey(name: 'title') this.title,
    @JsonKey(name: 'email') this.email,
    @JsonKey(name: 'socToken') this.socToken,
    @JsonKey(name: 'lname') this.lname,
    @JsonKey(name: 'fname') this.fname,
  });

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  @JsonKey(name: 'userId')
  final int? userId;
  @override
  @JsonKey(name: 'managerId')
  final int? managerId;
  @override
  @JsonKey(name: 'isManager')
  final String? isManager;
  @override
  @JsonKey(name: 'title')
  final String? title;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'socToken')
  final String? socToken;
  @override
  @JsonKey(name: 'lname')
  final String? lname;
  @override
  @JsonKey(name: 'fname')
  final String? fname;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'UserModel(userId: $userId, managerId: $managerId, isManager: $isManager, title: $title, email: $email, socToken: $socToken, lname: $lname, fname: $fname)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'UserModel'))
      ..add(DiagnosticsProperty('userId', userId))
      ..add(DiagnosticsProperty('managerId', managerId))
      ..add(DiagnosticsProperty('isManager', isManager))
      ..add(DiagnosticsProperty('title', title))
      ..add(DiagnosticsProperty('email', email))
      ..add(DiagnosticsProperty('socToken', socToken))
      ..add(DiagnosticsProperty('lname', lname))
      ..add(DiagnosticsProperty('fname', fname));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.managerId, managerId) ||
                other.managerId == managerId) &&
            (identical(other.isManager, isManager) ||
                other.isManager == isManager) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.socToken, socToken) ||
                other.socToken == socToken) &&
            (identical(other.lname, lname) || other.lname == lname) &&
            (identical(other.fname, fname) || other.fname == fname));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    userId,
    managerId,
    isManager,
    title,
    email,
    socToken,
    lname,
    fname,
  );

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(this);
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel({
    @JsonKey(name: 'userId') final int? userId,
    @JsonKey(name: 'managerId') final int? managerId,
    @JsonKey(name: 'isManager') final String? isManager,
    @JsonKey(name: 'title') final String? title,
    @JsonKey(name: 'email') final String? email,
    @JsonKey(name: 'socToken') final String? socToken,
    @JsonKey(name: 'lname') final String? lname,
    @JsonKey(name: 'fname') final String? fname,
  }) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  @JsonKey(name: 'userId')
  int? get userId;
  @override
  @JsonKey(name: 'managerId')
  int? get managerId;
  @override
  @JsonKey(name: 'isManager')
  String? get isManager;
  @override
  @JsonKey(name: 'title')
  String? get title;
  @override
  @JsonKey(name: 'email')
  String? get email;
  @override
  @JsonKey(name: 'socToken')
  String? get socToken;
  @override
  @JsonKey(name: 'lname')
  String? get lname;
  @override
  @JsonKey(name: 'fname')
  String? get fname;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
