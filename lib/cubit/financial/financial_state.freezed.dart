// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'financial_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FinancialState {
  RequestStatus get financialStatus => throw _privateConstructorUsedError;
  List<String> get financialList => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of FinancialState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialStateCopyWith<FinancialState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialStateCopyWith<$Res> {
  factory $FinancialStateCopyWith(
    FinancialState value,
    $Res Function(FinancialState) then,
  ) = _$FinancialStateCopyWithImpl<$Res, FinancialState>;
  @useResult
  $Res call({
    RequestStatus financialStatus,
    List<String> financialList,
    String? error,
  });
}

/// @nodoc
class _$FinancialStateCopyWithImpl<$Res, $Val extends FinancialState>
    implements $FinancialStateCopyWith<$Res> {
  _$FinancialStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinancialState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? financialStatus = null,
    Object? financialList = null,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            financialStatus: null == financialStatus
                ? _value.financialStatus
                : financialStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            financialList: null == financialList
                ? _value.financialList
                : financialList // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinancialStateImplCopyWith<$Res>
    implements $FinancialStateCopyWith<$Res> {
  factory _$$FinancialStateImplCopyWith(
    _$FinancialStateImpl value,
    $Res Function(_$FinancialStateImpl) then,
  ) = __$$FinancialStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus financialStatus,
    List<String> financialList,
    String? error,
  });
}

/// @nodoc
class __$$FinancialStateImplCopyWithImpl<$Res>
    extends _$FinancialStateCopyWithImpl<$Res, _$FinancialStateImpl>
    implements _$$FinancialStateImplCopyWith<$Res> {
  __$$FinancialStateImplCopyWithImpl(
    _$FinancialStateImpl _value,
    $Res Function(_$FinancialStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinancialState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? financialStatus = null,
    Object? financialList = null,
    Object? error = freezed,
  }) {
    return _then(
      _$FinancialStateImpl(
        financialStatus: null == financialStatus
            ? _value.financialStatus
            : financialStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        financialList: null == financialList
            ? _value._financialList
            : financialList // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$FinancialStateImpl extends _FinancialState {
  const _$FinancialStateImpl({
    this.financialStatus = RequestStatus.initial,
    final List<String> financialList = const [],
    this.error,
  }) : _financialList = financialList,
       super._();

  @override
  @JsonKey()
  final RequestStatus financialStatus;
  final List<String> _financialList;
  @override
  @JsonKey()
  List<String> get financialList {
    if (_financialList is EqualUnmodifiableListView) return _financialList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_financialList);
  }

  @override
  final String? error;

  @override
  String toString() {
    return 'FinancialState(financialStatus: $financialStatus, financialList: $financialList, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialStateImpl &&
            (identical(other.financialStatus, financialStatus) ||
                other.financialStatus == financialStatus) &&
            const DeepCollectionEquality().equals(
              other._financialList,
              _financialList,
            ) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    financialStatus,
    const DeepCollectionEquality().hash(_financialList),
    error,
  );

  /// Create a copy of FinancialState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialStateImplCopyWith<_$FinancialStateImpl> get copyWith =>
      __$$FinancialStateImplCopyWithImpl<_$FinancialStateImpl>(
        this,
        _$identity,
      );
}

abstract class _FinancialState extends FinancialState {
  const factory _FinancialState({
    final RequestStatus financialStatus,
    final List<String> financialList,
    final String? error,
  }) = _$FinancialStateImpl;
  const _FinancialState._() : super._();

  @override
  RequestStatus get financialStatus;
  @override
  List<String> get financialList;
  @override
  String? get error;

  /// Create a copy of FinancialState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialStateImplCopyWith<_$FinancialStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
