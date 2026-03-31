// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ProfileState {
  RequestStatus get skillsStatus => throw _privateConstructorUsedError;
  List<SkillsModel?> get skillsList => throw _privateConstructorUsedError;
  RequestStatus get projectsStatus => throw _privateConstructorUsedError;
  List<ProjectsModel?> get projectsList =>
      throw _privateConstructorUsedError; // ========================================
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProfileStateCopyWith<ProfileState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileStateCopyWith<$Res> {
  factory $ProfileStateCopyWith(
    ProfileState value,
    $Res Function(ProfileState) then,
  ) = _$ProfileStateCopyWithImpl<$Res, ProfileState>;
  @useResult
  $Res call({
    RequestStatus skillsStatus,
    List<SkillsModel?> skillsList,
    RequestStatus projectsStatus,
    List<ProjectsModel?> projectsList,
    String? error,
  });
}

/// @nodoc
class _$ProfileStateCopyWithImpl<$Res, $Val extends ProfileState>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? skillsStatus = null,
    Object? skillsList = null,
    Object? projectsStatus = null,
    Object? projectsList = null,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            skillsStatus: null == skillsStatus
                ? _value.skillsStatus
                : skillsStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            skillsList: null == skillsList
                ? _value.skillsList
                : skillsList // ignore: cast_nullable_to_non_nullable
                      as List<SkillsModel?>,
            projectsStatus: null == projectsStatus
                ? _value.projectsStatus
                : projectsStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            projectsList: null == projectsList
                ? _value.projectsList
                : projectsList // ignore: cast_nullable_to_non_nullable
                      as List<ProjectsModel?>,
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
abstract class _$$ProfileStateImplCopyWith<$Res>
    implements $ProfileStateCopyWith<$Res> {
  factory _$$ProfileStateImplCopyWith(
    _$ProfileStateImpl value,
    $Res Function(_$ProfileStateImpl) then,
  ) = __$$ProfileStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus skillsStatus,
    List<SkillsModel?> skillsList,
    RequestStatus projectsStatus,
    List<ProjectsModel?> projectsList,
    String? error,
  });
}

/// @nodoc
class __$$ProfileStateImplCopyWithImpl<$Res>
    extends _$ProfileStateCopyWithImpl<$Res, _$ProfileStateImpl>
    implements _$$ProfileStateImplCopyWith<$Res> {
  __$$ProfileStateImplCopyWithImpl(
    _$ProfileStateImpl _value,
    $Res Function(_$ProfileStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? skillsStatus = null,
    Object? skillsList = null,
    Object? projectsStatus = null,
    Object? projectsList = null,
    Object? error = freezed,
  }) {
    return _then(
      _$ProfileStateImpl(
        skillsStatus: null == skillsStatus
            ? _value.skillsStatus
            : skillsStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        skillsList: null == skillsList
            ? _value._skillsList
            : skillsList // ignore: cast_nullable_to_non_nullable
                  as List<SkillsModel?>,
        projectsStatus: null == projectsStatus
            ? _value.projectsStatus
            : projectsStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        projectsList: null == projectsList
            ? _value._projectsList
            : projectsList // ignore: cast_nullable_to_non_nullable
                  as List<ProjectsModel?>,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$ProfileStateImpl extends _ProfileState {
  const _$ProfileStateImpl({
    this.skillsStatus = RequestStatus.initial,
    final List<SkillsModel?> skillsList = const [],
    this.projectsStatus = RequestStatus.initial,
    final List<ProjectsModel?> projectsList = const [],
    this.error,
  }) : _skillsList = skillsList,
       _projectsList = projectsList,
       super._();

  @override
  @JsonKey()
  final RequestStatus skillsStatus;
  final List<SkillsModel?> _skillsList;
  @override
  @JsonKey()
  List<SkillsModel?> get skillsList {
    if (_skillsList is EqualUnmodifiableListView) return _skillsList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skillsList);
  }

  @override
  @JsonKey()
  final RequestStatus projectsStatus;
  final List<ProjectsModel?> _projectsList;
  @override
  @JsonKey()
  List<ProjectsModel?> get projectsList {
    if (_projectsList is EqualUnmodifiableListView) return _projectsList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_projectsList);
  }

  // ========================================
  @override
  final String? error;

  @override
  String toString() {
    return 'ProfileState(skillsStatus: $skillsStatus, skillsList: $skillsList, projectsStatus: $projectsStatus, projectsList: $projectsList, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileStateImpl &&
            (identical(other.skillsStatus, skillsStatus) ||
                other.skillsStatus == skillsStatus) &&
            const DeepCollectionEquality().equals(
              other._skillsList,
              _skillsList,
            ) &&
            (identical(other.projectsStatus, projectsStatus) ||
                other.projectsStatus == projectsStatus) &&
            const DeepCollectionEquality().equals(
              other._projectsList,
              _projectsList,
            ) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    skillsStatus,
    const DeepCollectionEquality().hash(_skillsList),
    projectsStatus,
    const DeepCollectionEquality().hash(_projectsList),
    error,
  );

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileStateImplCopyWith<_$ProfileStateImpl> get copyWith =>
      __$$ProfileStateImplCopyWithImpl<_$ProfileStateImpl>(this, _$identity);
}

abstract class _ProfileState extends ProfileState {
  const factory _ProfileState({
    final RequestStatus skillsStatus,
    final List<SkillsModel?> skillsList,
    final RequestStatus projectsStatus,
    final List<ProjectsModel?> projectsList,
    final String? error,
  }) = _$ProfileStateImpl;
  const _ProfileState._() : super._();

  @override
  RequestStatus get skillsStatus;
  @override
  List<SkillsModel?> get skillsList;
  @override
  RequestStatus get projectsStatus;
  @override
  List<ProjectsModel?> get projectsList; // ========================================
  @override
  String? get error;

  /// Create a copy of ProfileState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProfileStateImplCopyWith<_$ProfileStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
