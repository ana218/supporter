// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AuthState {
  RequestStatus get loginStatus =>
      throw _privateConstructorUsedError; // ========================================
  // 🔹 بيانات النماذج
  File? get image => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get password => throw _privateConstructorUsedError;
  String? get confirmPass => throw _privateConstructorUsedError;
  bool? get saveUser => throw _privateConstructorUsedError;
  UserModel? get user => throw _privateConstructorUsedError;
  bool? get darkMode => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthStateCopyWith<AuthState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) =
      _$AuthStateCopyWithImpl<$Res, AuthState>;
  @useResult
  $Res call({
    RequestStatus loginStatus,
    File? image,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? confirmPass,
    bool? saveUser,
    UserModel? user,
    bool? darkMode,
    String? error,
  });

  $UserModelCopyWith<$Res>? get user;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginStatus = null,
    Object? image = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? confirmPass = freezed,
    Object? saveUser = freezed,
    Object? user = freezed,
    Object? darkMode = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            loginStatus: null == loginStatus
                ? _value.loginStatus
                : loginStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            image: freezed == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as File?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
            password: freezed == password
                ? _value.password
                : password // ignore: cast_nullable_to_non_nullable
                      as String?,
            confirmPass: freezed == confirmPass
                ? _value.confirmPass
                : confirmPass // ignore: cast_nullable_to_non_nullable
                      as String?,
            saveUser: freezed == saveUser
                ? _value.saveUser
                : saveUser // ignore: cast_nullable_to_non_nullable
                      as bool?,
            user: freezed == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as UserModel?,
            darkMode: freezed == darkMode
                ? _value.darkMode
                : darkMode // ignore: cast_nullable_to_non_nullable
                      as bool?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthStateImplCopyWith<$Res>
    implements $AuthStateCopyWith<$Res> {
  factory _$$AuthStateImplCopyWith(
    _$AuthStateImpl value,
    $Res Function(_$AuthStateImpl) then,
  ) = __$$AuthStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus loginStatus,
    File? image,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? confirmPass,
    bool? saveUser,
    UserModel? user,
    bool? darkMode,
    String? error,
  });

  @override
  $UserModelCopyWith<$Res>? get user;
}

/// @nodoc
class __$$AuthStateImplCopyWithImpl<$Res>
    extends _$AuthStateCopyWithImpl<$Res, _$AuthStateImpl>
    implements _$$AuthStateImplCopyWith<$Res> {
  __$$AuthStateImplCopyWithImpl(
    _$AuthStateImpl _value,
    $Res Function(_$AuthStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginStatus = null,
    Object? image = freezed,
    Object? name = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? confirmPass = freezed,
    Object? saveUser = freezed,
    Object? user = freezed,
    Object? darkMode = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$AuthStateImpl(
        loginStatus: null == loginStatus
            ? _value.loginStatus
            : loginStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as File?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        password: freezed == password
            ? _value.password
            : password // ignore: cast_nullable_to_non_nullable
                  as String?,
        confirmPass: freezed == confirmPass
            ? _value.confirmPass
            : confirmPass // ignore: cast_nullable_to_non_nullable
                  as String?,
        saveUser: freezed == saveUser
            ? _value.saveUser
            : saveUser // ignore: cast_nullable_to_non_nullable
                  as bool?,
        user: freezed == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as UserModel?,
        darkMode: freezed == darkMode
            ? _value.darkMode
            : darkMode // ignore: cast_nullable_to_non_nullable
                  as bool?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$AuthStateImpl extends _AuthState {
  const _$AuthStateImpl({
    this.loginStatus = RequestStatus.initial,
    this.image,
    this.name,
    this.email,
    this.phone,
    this.password,
    this.confirmPass,
    this.saveUser,
    this.user,
    this.darkMode,
    this.error,
  }) : super._();

  @override
  @JsonKey()
  final RequestStatus loginStatus;
  // ========================================
  // 🔹 بيانات النماذج
  @override
  final File? image;
  @override
  final String? name;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? password;
  @override
  final String? confirmPass;
  @override
  final bool? saveUser;
  @override
  final UserModel? user;
  @override
  final bool? darkMode;
  @override
  final String? error;

  @override
  String toString() {
    return 'AuthState(loginStatus: $loginStatus, image: $image, name: $name, email: $email, phone: $phone, password: $password, confirmPass: $confirmPass, saveUser: $saveUser, user: $user, darkMode: $darkMode, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthStateImpl &&
            (identical(other.loginStatus, loginStatus) ||
                other.loginStatus == loginStatus) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPass, confirmPass) ||
                other.confirmPass == confirmPass) &&
            (identical(other.saveUser, saveUser) ||
                other.saveUser == saveUser) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.darkMode, darkMode) ||
                other.darkMode == darkMode) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    loginStatus,
    image,
    name,
    email,
    phone,
    password,
    confirmPass,
    saveUser,
    user,
    darkMode,
    error,
  );

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      __$$AuthStateImplCopyWithImpl<_$AuthStateImpl>(this, _$identity);
}

abstract class _AuthState extends AuthState {
  const factory _AuthState({
    final RequestStatus loginStatus,
    final File? image,
    final String? name,
    final String? email,
    final String? phone,
    final String? password,
    final String? confirmPass,
    final bool? saveUser,
    final UserModel? user,
    final bool? darkMode,
    final String? error,
  }) = _$AuthStateImpl;
  const _AuthState._() : super._();

  @override
  RequestStatus get loginStatus; // ========================================
  // 🔹 بيانات النماذج
  @override
  File? get image;
  @override
  String? get name;
  @override
  String? get email;
  @override
  String? get phone;
  @override
  String? get password;
  @override
  String? get confirmPass;
  @override
  bool? get saveUser;
  @override
  UserModel? get user;
  @override
  bool? get darkMode;
  @override
  String? get error;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
