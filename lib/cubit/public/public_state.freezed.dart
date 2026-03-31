// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'public_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$PublicState {
  RequestStatus get assigneeStatus => throw _privateConstructorUsedError;
  List<AssigneeModel?> get assigneeList => throw _privateConstructorUsedError;
  List<AssigneeModel?> get assigneeSelected =>
      throw _privateConstructorUsedError;
  RequestStatus get statusListStatus => throw _privateConstructorUsedError;
  List<StatusModel?> get statusList => throw _privateConstructorUsedError;
  StatusModel? get statusSelect =>
      throw _privateConstructorUsedError; // ========================================
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of PublicState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PublicStateCopyWith<PublicState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PublicStateCopyWith<$Res> {
  factory $PublicStateCopyWith(
    PublicState value,
    $Res Function(PublicState) then,
  ) = _$PublicStateCopyWithImpl<$Res, PublicState>;
  @useResult
  $Res call({
    RequestStatus assigneeStatus,
    List<AssigneeModel?> assigneeList,
    List<AssigneeModel?> assigneeSelected,
    RequestStatus statusListStatus,
    List<StatusModel?> statusList,
    StatusModel? statusSelect,
    String? error,
  });

  $StatusModelCopyWith<$Res>? get statusSelect;
}

/// @nodoc
class _$PublicStateCopyWithImpl<$Res, $Val extends PublicState>
    implements $PublicStateCopyWith<$Res> {
  _$PublicStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PublicState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assigneeStatus = null,
    Object? assigneeList = null,
    Object? assigneeSelected = null,
    Object? statusListStatus = null,
    Object? statusList = null,
    Object? statusSelect = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            assigneeStatus: null == assigneeStatus
                ? _value.assigneeStatus
                : assigneeStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            assigneeList: null == assigneeList
                ? _value.assigneeList
                : assigneeList // ignore: cast_nullable_to_non_nullable
                      as List<AssigneeModel?>,
            assigneeSelected: null == assigneeSelected
                ? _value.assigneeSelected
                : assigneeSelected // ignore: cast_nullable_to_non_nullable
                      as List<AssigneeModel?>,
            statusListStatus: null == statusListStatus
                ? _value.statusListStatus
                : statusListStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            statusList: null == statusList
                ? _value.statusList
                : statusList // ignore: cast_nullable_to_non_nullable
                      as List<StatusModel?>,
            statusSelect: freezed == statusSelect
                ? _value.statusSelect
                : statusSelect // ignore: cast_nullable_to_non_nullable
                      as StatusModel?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of PublicState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatusModelCopyWith<$Res>? get statusSelect {
    if (_value.statusSelect == null) {
      return null;
    }

    return $StatusModelCopyWith<$Res>(_value.statusSelect!, (value) {
      return _then(_value.copyWith(statusSelect: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PublicStateImplCopyWith<$Res>
    implements $PublicStateCopyWith<$Res> {
  factory _$$PublicStateImplCopyWith(
    _$PublicStateImpl value,
    $Res Function(_$PublicStateImpl) then,
  ) = __$$PublicStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus assigneeStatus,
    List<AssigneeModel?> assigneeList,
    List<AssigneeModel?> assigneeSelected,
    RequestStatus statusListStatus,
    List<StatusModel?> statusList,
    StatusModel? statusSelect,
    String? error,
  });

  @override
  $StatusModelCopyWith<$Res>? get statusSelect;
}

/// @nodoc
class __$$PublicStateImplCopyWithImpl<$Res>
    extends _$PublicStateCopyWithImpl<$Res, _$PublicStateImpl>
    implements _$$PublicStateImplCopyWith<$Res> {
  __$$PublicStateImplCopyWithImpl(
    _$PublicStateImpl _value,
    $Res Function(_$PublicStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PublicState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assigneeStatus = null,
    Object? assigneeList = null,
    Object? assigneeSelected = null,
    Object? statusListStatus = null,
    Object? statusList = null,
    Object? statusSelect = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$PublicStateImpl(
        assigneeStatus: null == assigneeStatus
            ? _value.assigneeStatus
            : assigneeStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        assigneeList: null == assigneeList
            ? _value._assigneeList
            : assigneeList // ignore: cast_nullable_to_non_nullable
                  as List<AssigneeModel?>,
        assigneeSelected: null == assigneeSelected
            ? _value._assigneeSelected
            : assigneeSelected // ignore: cast_nullable_to_non_nullable
                  as List<AssigneeModel?>,
        statusListStatus: null == statusListStatus
            ? _value.statusListStatus
            : statusListStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        statusList: null == statusList
            ? _value._statusList
            : statusList // ignore: cast_nullable_to_non_nullable
                  as List<StatusModel?>,
        statusSelect: freezed == statusSelect
            ? _value.statusSelect
            : statusSelect // ignore: cast_nullable_to_non_nullable
                  as StatusModel?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$PublicStateImpl extends _PublicState {
  const _$PublicStateImpl({
    this.assigneeStatus = RequestStatus.initial,
    final List<AssigneeModel?> assigneeList = const [],
    final List<AssigneeModel?> assigneeSelected = const [],
    this.statusListStatus = RequestStatus.initial,
    final List<StatusModel?> statusList = const [],
    this.statusSelect,
    this.error,
  }) : _assigneeList = assigneeList,
       _assigneeSelected = assigneeSelected,
       _statusList = statusList,
       super._();

  @override
  @JsonKey()
  final RequestStatus assigneeStatus;
  final List<AssigneeModel?> _assigneeList;
  @override
  @JsonKey()
  List<AssigneeModel?> get assigneeList {
    if (_assigneeList is EqualUnmodifiableListView) return _assigneeList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assigneeList);
  }

  final List<AssigneeModel?> _assigneeSelected;
  @override
  @JsonKey()
  List<AssigneeModel?> get assigneeSelected {
    if (_assigneeSelected is EqualUnmodifiableListView)
      return _assigneeSelected;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assigneeSelected);
  }

  @override
  @JsonKey()
  final RequestStatus statusListStatus;
  final List<StatusModel?> _statusList;
  @override
  @JsonKey()
  List<StatusModel?> get statusList {
    if (_statusList is EqualUnmodifiableListView) return _statusList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_statusList);
  }

  @override
  final StatusModel? statusSelect;
  // ========================================
  @override
  final String? error;

  @override
  String toString() {
    return 'PublicState(assigneeStatus: $assigneeStatus, assigneeList: $assigneeList, assigneeSelected: $assigneeSelected, statusListStatus: $statusListStatus, statusList: $statusList, statusSelect: $statusSelect, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PublicStateImpl &&
            (identical(other.assigneeStatus, assigneeStatus) ||
                other.assigneeStatus == assigneeStatus) &&
            const DeepCollectionEquality().equals(
              other._assigneeList,
              _assigneeList,
            ) &&
            const DeepCollectionEquality().equals(
              other._assigneeSelected,
              _assigneeSelected,
            ) &&
            (identical(other.statusListStatus, statusListStatus) ||
                other.statusListStatus == statusListStatus) &&
            const DeepCollectionEquality().equals(
              other._statusList,
              _statusList,
            ) &&
            (identical(other.statusSelect, statusSelect) ||
                other.statusSelect == statusSelect) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    assigneeStatus,
    const DeepCollectionEquality().hash(_assigneeList),
    const DeepCollectionEquality().hash(_assigneeSelected),
    statusListStatus,
    const DeepCollectionEquality().hash(_statusList),
    statusSelect,
    error,
  );

  /// Create a copy of PublicState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PublicStateImplCopyWith<_$PublicStateImpl> get copyWith =>
      __$$PublicStateImplCopyWithImpl<_$PublicStateImpl>(this, _$identity);
}

abstract class _PublicState extends PublicState {
  const factory _PublicState({
    final RequestStatus assigneeStatus,
    final List<AssigneeModel?> assigneeList,
    final List<AssigneeModel?> assigneeSelected,
    final RequestStatus statusListStatus,
    final List<StatusModel?> statusList,
    final StatusModel? statusSelect,
    final String? error,
  }) = _$PublicStateImpl;
  const _PublicState._() : super._();

  @override
  RequestStatus get assigneeStatus;
  @override
  List<AssigneeModel?> get assigneeList;
  @override
  List<AssigneeModel?> get assigneeSelected;
  @override
  RequestStatus get statusListStatus;
  @override
  List<StatusModel?> get statusList;
  @override
  StatusModel? get statusSelect; // ========================================
  @override
  String? get error;

  /// Create a copy of PublicState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PublicStateImplCopyWith<_$PublicStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
