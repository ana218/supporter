// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MeetingState {
  RequestStatus get deleteMeetingStatus => throw _privateConstructorUsedError;
  RequestStatus get reviewMeetingStatus => throw _privateConstructorUsedError;
  List<ReviewMeetingModel?> get reviewMeetingList =>
      throw _privateConstructorUsedError;
  List<ReviewMeetingModel?>? get reviewMeetingFilterList =>
      throw _privateConstructorUsedError;
  LocalStatusModel? get localStatusSelect => throw _privateConstructorUsedError;
  ReviewMeetingModel? get reviewMeetingSelect =>
      throw _privateConstructorUsedError; // ========================================
  RequestStatus get initiativesStatus => throw _privateConstructorUsedError;
  List<InitiativesModel?> get initiativesList =>
      throw _privateConstructorUsedError;
  InitiativesModel? get initiativesSelect =>
      throw _privateConstructorUsedError; // ========================================
  RequestStatus get projectStatus => throw _privateConstructorUsedError;
  List<ProjectsByInitiativesModel?> get projectList =>
      throw _privateConstructorUsedError;
  ProjectsByInitiativesModel? get projectSelect =>
      throw _privateConstructorUsedError; // ========================================
  RequestStatus get attenUsersStatus => throw _privateConstructorUsedError;
  List<AttenUsersModel?> get attenUsersList =>
      throw _privateConstructorUsedError;
  List<AttenUsersModel?> get attenUsersSelect =>
      throw _privateConstructorUsedError; // ========================================
  RequestStatus get agendaStatus => throw _privateConstructorUsedError;
  List<AgendaModel?> get getAgendaList =>
      throw _privateConstructorUsedError; // ========================================
  RequestStatus get updateMeetingStatus => throw _privateConstructorUsedError;
  RequestStatus get addMeetingStatus => throw _privateConstructorUsedError;
  int? get meetingStatus => throw _privateConstructorUsedError;
  String? get meetingName => throw _privateConstructorUsedError;
  String? get meetingDate => throw _privateConstructorUsedError;
  String? get agenda => throw _privateConstructorUsedError;
  List<String?> get agendaList =>
      throw _privateConstructorUsedError; // ========================================
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeetingStateCopyWith<MeetingState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeetingStateCopyWith<$Res> {
  factory $MeetingStateCopyWith(
    MeetingState value,
    $Res Function(MeetingState) then,
  ) = _$MeetingStateCopyWithImpl<$Res, MeetingState>;
  @useResult
  $Res call({
    RequestStatus deleteMeetingStatus,
    RequestStatus reviewMeetingStatus,
    List<ReviewMeetingModel?> reviewMeetingList,
    List<ReviewMeetingModel?>? reviewMeetingFilterList,
    LocalStatusModel? localStatusSelect,
    ReviewMeetingModel? reviewMeetingSelect,
    RequestStatus initiativesStatus,
    List<InitiativesModel?> initiativesList,
    InitiativesModel? initiativesSelect,
    RequestStatus projectStatus,
    List<ProjectsByInitiativesModel?> projectList,
    ProjectsByInitiativesModel? projectSelect,
    RequestStatus attenUsersStatus,
    List<AttenUsersModel?> attenUsersList,
    List<AttenUsersModel?> attenUsersSelect,
    RequestStatus agendaStatus,
    List<AgendaModel?> getAgendaList,
    RequestStatus updateMeetingStatus,
    RequestStatus addMeetingStatus,
    int? meetingStatus,
    String? meetingName,
    String? meetingDate,
    String? agenda,
    List<String?> agendaList,
    String? error,
  });

  $ReviewMeetingModelCopyWith<$Res>? get reviewMeetingSelect;
  $InitiativesModelCopyWith<$Res>? get initiativesSelect;
  $ProjectsByInitiativesModelCopyWith<$Res>? get projectSelect;
}

/// @nodoc
class _$MeetingStateCopyWithImpl<$Res, $Val extends MeetingState>
    implements $MeetingStateCopyWith<$Res> {
  _$MeetingStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deleteMeetingStatus = null,
    Object? reviewMeetingStatus = null,
    Object? reviewMeetingList = null,
    Object? reviewMeetingFilterList = freezed,
    Object? localStatusSelect = freezed,
    Object? reviewMeetingSelect = freezed,
    Object? initiativesStatus = null,
    Object? initiativesList = null,
    Object? initiativesSelect = freezed,
    Object? projectStatus = null,
    Object? projectList = null,
    Object? projectSelect = freezed,
    Object? attenUsersStatus = null,
    Object? attenUsersList = null,
    Object? attenUsersSelect = null,
    Object? agendaStatus = null,
    Object? getAgendaList = null,
    Object? updateMeetingStatus = null,
    Object? addMeetingStatus = null,
    Object? meetingStatus = freezed,
    Object? meetingName = freezed,
    Object? meetingDate = freezed,
    Object? agenda = freezed,
    Object? agendaList = null,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            deleteMeetingStatus: null == deleteMeetingStatus
                ? _value.deleteMeetingStatus
                : deleteMeetingStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            reviewMeetingStatus: null == reviewMeetingStatus
                ? _value.reviewMeetingStatus
                : reviewMeetingStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            reviewMeetingList: null == reviewMeetingList
                ? _value.reviewMeetingList
                : reviewMeetingList // ignore: cast_nullable_to_non_nullable
                      as List<ReviewMeetingModel?>,
            reviewMeetingFilterList: freezed == reviewMeetingFilterList
                ? _value.reviewMeetingFilterList
                : reviewMeetingFilterList // ignore: cast_nullable_to_non_nullable
                      as List<ReviewMeetingModel?>?,
            localStatusSelect: freezed == localStatusSelect
                ? _value.localStatusSelect
                : localStatusSelect // ignore: cast_nullable_to_non_nullable
                      as LocalStatusModel?,
            reviewMeetingSelect: freezed == reviewMeetingSelect
                ? _value.reviewMeetingSelect
                : reviewMeetingSelect // ignore: cast_nullable_to_non_nullable
                      as ReviewMeetingModel?,
            initiativesStatus: null == initiativesStatus
                ? _value.initiativesStatus
                : initiativesStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            initiativesList: null == initiativesList
                ? _value.initiativesList
                : initiativesList // ignore: cast_nullable_to_non_nullable
                      as List<InitiativesModel?>,
            initiativesSelect: freezed == initiativesSelect
                ? _value.initiativesSelect
                : initiativesSelect // ignore: cast_nullable_to_non_nullable
                      as InitiativesModel?,
            projectStatus: null == projectStatus
                ? _value.projectStatus
                : projectStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            projectList: null == projectList
                ? _value.projectList
                : projectList // ignore: cast_nullable_to_non_nullable
                      as List<ProjectsByInitiativesModel?>,
            projectSelect: freezed == projectSelect
                ? _value.projectSelect
                : projectSelect // ignore: cast_nullable_to_non_nullable
                      as ProjectsByInitiativesModel?,
            attenUsersStatus: null == attenUsersStatus
                ? _value.attenUsersStatus
                : attenUsersStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            attenUsersList: null == attenUsersList
                ? _value.attenUsersList
                : attenUsersList // ignore: cast_nullable_to_non_nullable
                      as List<AttenUsersModel?>,
            attenUsersSelect: null == attenUsersSelect
                ? _value.attenUsersSelect
                : attenUsersSelect // ignore: cast_nullable_to_non_nullable
                      as List<AttenUsersModel?>,
            agendaStatus: null == agendaStatus
                ? _value.agendaStatus
                : agendaStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            getAgendaList: null == getAgendaList
                ? _value.getAgendaList
                : getAgendaList // ignore: cast_nullable_to_non_nullable
                      as List<AgendaModel?>,
            updateMeetingStatus: null == updateMeetingStatus
                ? _value.updateMeetingStatus
                : updateMeetingStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            addMeetingStatus: null == addMeetingStatus
                ? _value.addMeetingStatus
                : addMeetingStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            meetingStatus: freezed == meetingStatus
                ? _value.meetingStatus
                : meetingStatus // ignore: cast_nullable_to_non_nullable
                      as int?,
            meetingName: freezed == meetingName
                ? _value.meetingName
                : meetingName // ignore: cast_nullable_to_non_nullable
                      as String?,
            meetingDate: freezed == meetingDate
                ? _value.meetingDate
                : meetingDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            agenda: freezed == agenda
                ? _value.agenda
                : agenda // ignore: cast_nullable_to_non_nullable
                      as String?,
            agendaList: null == agendaList
                ? _value.agendaList
                : agendaList // ignore: cast_nullable_to_non_nullable
                      as List<String?>,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReviewMeetingModelCopyWith<$Res>? get reviewMeetingSelect {
    if (_value.reviewMeetingSelect == null) {
      return null;
    }

    return $ReviewMeetingModelCopyWith<$Res>(_value.reviewMeetingSelect!, (
      value,
    ) {
      return _then(_value.copyWith(reviewMeetingSelect: value) as $Val);
    });
  }

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InitiativesModelCopyWith<$Res>? get initiativesSelect {
    if (_value.initiativesSelect == null) {
      return null;
    }

    return $InitiativesModelCopyWith<$Res>(_value.initiativesSelect!, (value) {
      return _then(_value.copyWith(initiativesSelect: value) as $Val);
    });
  }

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProjectsByInitiativesModelCopyWith<$Res>? get projectSelect {
    if (_value.projectSelect == null) {
      return null;
    }

    return $ProjectsByInitiativesModelCopyWith<$Res>(_value.projectSelect!, (
      value,
    ) {
      return _then(_value.copyWith(projectSelect: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MeetingStateImplCopyWith<$Res>
    implements $MeetingStateCopyWith<$Res> {
  factory _$$MeetingStateImplCopyWith(
    _$MeetingStateImpl value,
    $Res Function(_$MeetingStateImpl) then,
  ) = __$$MeetingStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus deleteMeetingStatus,
    RequestStatus reviewMeetingStatus,
    List<ReviewMeetingModel?> reviewMeetingList,
    List<ReviewMeetingModel?>? reviewMeetingFilterList,
    LocalStatusModel? localStatusSelect,
    ReviewMeetingModel? reviewMeetingSelect,
    RequestStatus initiativesStatus,
    List<InitiativesModel?> initiativesList,
    InitiativesModel? initiativesSelect,
    RequestStatus projectStatus,
    List<ProjectsByInitiativesModel?> projectList,
    ProjectsByInitiativesModel? projectSelect,
    RequestStatus attenUsersStatus,
    List<AttenUsersModel?> attenUsersList,
    List<AttenUsersModel?> attenUsersSelect,
    RequestStatus agendaStatus,
    List<AgendaModel?> getAgendaList,
    RequestStatus updateMeetingStatus,
    RequestStatus addMeetingStatus,
    int? meetingStatus,
    String? meetingName,
    String? meetingDate,
    String? agenda,
    List<String?> agendaList,
    String? error,
  });

  @override
  $ReviewMeetingModelCopyWith<$Res>? get reviewMeetingSelect;
  @override
  $InitiativesModelCopyWith<$Res>? get initiativesSelect;
  @override
  $ProjectsByInitiativesModelCopyWith<$Res>? get projectSelect;
}

/// @nodoc
class __$$MeetingStateImplCopyWithImpl<$Res>
    extends _$MeetingStateCopyWithImpl<$Res, _$MeetingStateImpl>
    implements _$$MeetingStateImplCopyWith<$Res> {
  __$$MeetingStateImplCopyWithImpl(
    _$MeetingStateImpl _value,
    $Res Function(_$MeetingStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deleteMeetingStatus = null,
    Object? reviewMeetingStatus = null,
    Object? reviewMeetingList = null,
    Object? reviewMeetingFilterList = freezed,
    Object? localStatusSelect = freezed,
    Object? reviewMeetingSelect = freezed,
    Object? initiativesStatus = null,
    Object? initiativesList = null,
    Object? initiativesSelect = freezed,
    Object? projectStatus = null,
    Object? projectList = null,
    Object? projectSelect = freezed,
    Object? attenUsersStatus = null,
    Object? attenUsersList = null,
    Object? attenUsersSelect = null,
    Object? agendaStatus = null,
    Object? getAgendaList = null,
    Object? updateMeetingStatus = null,
    Object? addMeetingStatus = null,
    Object? meetingStatus = freezed,
    Object? meetingName = freezed,
    Object? meetingDate = freezed,
    Object? agenda = freezed,
    Object? agendaList = null,
    Object? error = freezed,
  }) {
    return _then(
      _$MeetingStateImpl(
        deleteMeetingStatus: null == deleteMeetingStatus
            ? _value.deleteMeetingStatus
            : deleteMeetingStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        reviewMeetingStatus: null == reviewMeetingStatus
            ? _value.reviewMeetingStatus
            : reviewMeetingStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        reviewMeetingList: null == reviewMeetingList
            ? _value._reviewMeetingList
            : reviewMeetingList // ignore: cast_nullable_to_non_nullable
                  as List<ReviewMeetingModel?>,
        reviewMeetingFilterList: freezed == reviewMeetingFilterList
            ? _value._reviewMeetingFilterList
            : reviewMeetingFilterList // ignore: cast_nullable_to_non_nullable
                  as List<ReviewMeetingModel?>?,
        localStatusSelect: freezed == localStatusSelect
            ? _value.localStatusSelect
            : localStatusSelect // ignore: cast_nullable_to_non_nullable
                  as LocalStatusModel?,
        reviewMeetingSelect: freezed == reviewMeetingSelect
            ? _value.reviewMeetingSelect
            : reviewMeetingSelect // ignore: cast_nullable_to_non_nullable
                  as ReviewMeetingModel?,
        initiativesStatus: null == initiativesStatus
            ? _value.initiativesStatus
            : initiativesStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        initiativesList: null == initiativesList
            ? _value._initiativesList
            : initiativesList // ignore: cast_nullable_to_non_nullable
                  as List<InitiativesModel?>,
        initiativesSelect: freezed == initiativesSelect
            ? _value.initiativesSelect
            : initiativesSelect // ignore: cast_nullable_to_non_nullable
                  as InitiativesModel?,
        projectStatus: null == projectStatus
            ? _value.projectStatus
            : projectStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        projectList: null == projectList
            ? _value._projectList
            : projectList // ignore: cast_nullable_to_non_nullable
                  as List<ProjectsByInitiativesModel?>,
        projectSelect: freezed == projectSelect
            ? _value.projectSelect
            : projectSelect // ignore: cast_nullable_to_non_nullable
                  as ProjectsByInitiativesModel?,
        attenUsersStatus: null == attenUsersStatus
            ? _value.attenUsersStatus
            : attenUsersStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        attenUsersList: null == attenUsersList
            ? _value._attenUsersList
            : attenUsersList // ignore: cast_nullable_to_non_nullable
                  as List<AttenUsersModel?>,
        attenUsersSelect: null == attenUsersSelect
            ? _value._attenUsersSelect
            : attenUsersSelect // ignore: cast_nullable_to_non_nullable
                  as List<AttenUsersModel?>,
        agendaStatus: null == agendaStatus
            ? _value.agendaStatus
            : agendaStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        getAgendaList: null == getAgendaList
            ? _value._getAgendaList
            : getAgendaList // ignore: cast_nullable_to_non_nullable
                  as List<AgendaModel?>,
        updateMeetingStatus: null == updateMeetingStatus
            ? _value.updateMeetingStatus
            : updateMeetingStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        addMeetingStatus: null == addMeetingStatus
            ? _value.addMeetingStatus
            : addMeetingStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        meetingStatus: freezed == meetingStatus
            ? _value.meetingStatus
            : meetingStatus // ignore: cast_nullable_to_non_nullable
                  as int?,
        meetingName: freezed == meetingName
            ? _value.meetingName
            : meetingName // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingDate: freezed == meetingDate
            ? _value.meetingDate
            : meetingDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        agenda: freezed == agenda
            ? _value.agenda
            : agenda // ignore: cast_nullable_to_non_nullable
                  as String?,
        agendaList: null == agendaList
            ? _value._agendaList
            : agendaList // ignore: cast_nullable_to_non_nullable
                  as List<String?>,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$MeetingStateImpl extends _MeetingState {
  const _$MeetingStateImpl({
    this.deleteMeetingStatus = RequestStatus.initial,
    this.reviewMeetingStatus = RequestStatus.initial,
    final List<ReviewMeetingModel?> reviewMeetingList = const [],
    final List<ReviewMeetingModel?>? reviewMeetingFilterList,
    this.localStatusSelect,
    this.reviewMeetingSelect,
    this.initiativesStatus = RequestStatus.initial,
    final List<InitiativesModel?> initiativesList = const [],
    this.initiativesSelect,
    this.projectStatus = RequestStatus.initial,
    final List<ProjectsByInitiativesModel?> projectList = const [],
    this.projectSelect,
    this.attenUsersStatus = RequestStatus.initial,
    final List<AttenUsersModel?> attenUsersList = const [],
    final List<AttenUsersModel?> attenUsersSelect = const [],
    this.agendaStatus = RequestStatus.initial,
    final List<AgendaModel?> getAgendaList = const [],
    this.updateMeetingStatus = RequestStatus.initial,
    this.addMeetingStatus = RequestStatus.initial,
    this.meetingStatus,
    this.meetingName,
    this.meetingDate,
    this.agenda,
    final List<String?> agendaList = const [],
    this.error,
  }) : _reviewMeetingList = reviewMeetingList,
       _reviewMeetingFilterList = reviewMeetingFilterList,
       _initiativesList = initiativesList,
       _projectList = projectList,
       _attenUsersList = attenUsersList,
       _attenUsersSelect = attenUsersSelect,
       _getAgendaList = getAgendaList,
       _agendaList = agendaList,
       super._();

  @override
  @JsonKey()
  final RequestStatus deleteMeetingStatus;
  @override
  @JsonKey()
  final RequestStatus reviewMeetingStatus;
  final List<ReviewMeetingModel?> _reviewMeetingList;
  @override
  @JsonKey()
  List<ReviewMeetingModel?> get reviewMeetingList {
    if (_reviewMeetingList is EqualUnmodifiableListView)
      return _reviewMeetingList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_reviewMeetingList);
  }

  final List<ReviewMeetingModel?>? _reviewMeetingFilterList;
  @override
  List<ReviewMeetingModel?>? get reviewMeetingFilterList {
    final value = _reviewMeetingFilterList;
    if (value == null) return null;
    if (_reviewMeetingFilterList is EqualUnmodifiableListView)
      return _reviewMeetingFilterList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final LocalStatusModel? localStatusSelect;
  @override
  final ReviewMeetingModel? reviewMeetingSelect;
  // ========================================
  @override
  @JsonKey()
  final RequestStatus initiativesStatus;
  final List<InitiativesModel?> _initiativesList;
  @override
  @JsonKey()
  List<InitiativesModel?> get initiativesList {
    if (_initiativesList is EqualUnmodifiableListView) return _initiativesList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_initiativesList);
  }

  @override
  final InitiativesModel? initiativesSelect;
  // ========================================
  @override
  @JsonKey()
  final RequestStatus projectStatus;
  final List<ProjectsByInitiativesModel?> _projectList;
  @override
  @JsonKey()
  List<ProjectsByInitiativesModel?> get projectList {
    if (_projectList is EqualUnmodifiableListView) return _projectList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_projectList);
  }

  @override
  final ProjectsByInitiativesModel? projectSelect;
  // ========================================
  @override
  @JsonKey()
  final RequestStatus attenUsersStatus;
  final List<AttenUsersModel?> _attenUsersList;
  @override
  @JsonKey()
  List<AttenUsersModel?> get attenUsersList {
    if (_attenUsersList is EqualUnmodifiableListView) return _attenUsersList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attenUsersList);
  }

  final List<AttenUsersModel?> _attenUsersSelect;
  @override
  @JsonKey()
  List<AttenUsersModel?> get attenUsersSelect {
    if (_attenUsersSelect is EqualUnmodifiableListView)
      return _attenUsersSelect;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attenUsersSelect);
  }

  // ========================================
  @override
  @JsonKey()
  final RequestStatus agendaStatus;
  final List<AgendaModel?> _getAgendaList;
  @override
  @JsonKey()
  List<AgendaModel?> get getAgendaList {
    if (_getAgendaList is EqualUnmodifiableListView) return _getAgendaList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_getAgendaList);
  }

  // ========================================
  @override
  @JsonKey()
  final RequestStatus updateMeetingStatus;
  @override
  @JsonKey()
  final RequestStatus addMeetingStatus;
  @override
  final int? meetingStatus;
  @override
  final String? meetingName;
  @override
  final String? meetingDate;
  @override
  final String? agenda;
  final List<String?> _agendaList;
  @override
  @JsonKey()
  List<String?> get agendaList {
    if (_agendaList is EqualUnmodifiableListView) return _agendaList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_agendaList);
  }

  // ========================================
  @override
  final String? error;

  @override
  String toString() {
    return 'MeetingState(deleteMeetingStatus: $deleteMeetingStatus, reviewMeetingStatus: $reviewMeetingStatus, reviewMeetingList: $reviewMeetingList, reviewMeetingFilterList: $reviewMeetingFilterList, localStatusSelect: $localStatusSelect, reviewMeetingSelect: $reviewMeetingSelect, initiativesStatus: $initiativesStatus, initiativesList: $initiativesList, initiativesSelect: $initiativesSelect, projectStatus: $projectStatus, projectList: $projectList, projectSelect: $projectSelect, attenUsersStatus: $attenUsersStatus, attenUsersList: $attenUsersList, attenUsersSelect: $attenUsersSelect, agendaStatus: $agendaStatus, getAgendaList: $getAgendaList, updateMeetingStatus: $updateMeetingStatus, addMeetingStatus: $addMeetingStatus, meetingStatus: $meetingStatus, meetingName: $meetingName, meetingDate: $meetingDate, agenda: $agenda, agendaList: $agendaList, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingStateImpl &&
            (identical(other.deleteMeetingStatus, deleteMeetingStatus) ||
                other.deleteMeetingStatus == deleteMeetingStatus) &&
            (identical(other.reviewMeetingStatus, reviewMeetingStatus) ||
                other.reviewMeetingStatus == reviewMeetingStatus) &&
            const DeepCollectionEquality().equals(
              other._reviewMeetingList,
              _reviewMeetingList,
            ) &&
            const DeepCollectionEquality().equals(
              other._reviewMeetingFilterList,
              _reviewMeetingFilterList,
            ) &&
            (identical(other.localStatusSelect, localStatusSelect) ||
                other.localStatusSelect == localStatusSelect) &&
            (identical(other.reviewMeetingSelect, reviewMeetingSelect) ||
                other.reviewMeetingSelect == reviewMeetingSelect) &&
            (identical(other.initiativesStatus, initiativesStatus) ||
                other.initiativesStatus == initiativesStatus) &&
            const DeepCollectionEquality().equals(
              other._initiativesList,
              _initiativesList,
            ) &&
            (identical(other.initiativesSelect, initiativesSelect) ||
                other.initiativesSelect == initiativesSelect) &&
            (identical(other.projectStatus, projectStatus) ||
                other.projectStatus == projectStatus) &&
            const DeepCollectionEquality().equals(
              other._projectList,
              _projectList,
            ) &&
            (identical(other.projectSelect, projectSelect) ||
                other.projectSelect == projectSelect) &&
            (identical(other.attenUsersStatus, attenUsersStatus) ||
                other.attenUsersStatus == attenUsersStatus) &&
            const DeepCollectionEquality().equals(
              other._attenUsersList,
              _attenUsersList,
            ) &&
            const DeepCollectionEquality().equals(
              other._attenUsersSelect,
              _attenUsersSelect,
            ) &&
            (identical(other.agendaStatus, agendaStatus) ||
                other.agendaStatus == agendaStatus) &&
            const DeepCollectionEquality().equals(
              other._getAgendaList,
              _getAgendaList,
            ) &&
            (identical(other.updateMeetingStatus, updateMeetingStatus) ||
                other.updateMeetingStatus == updateMeetingStatus) &&
            (identical(other.addMeetingStatus, addMeetingStatus) ||
                other.addMeetingStatus == addMeetingStatus) &&
            (identical(other.meetingStatus, meetingStatus) ||
                other.meetingStatus == meetingStatus) &&
            (identical(other.meetingName, meetingName) ||
                other.meetingName == meetingName) &&
            (identical(other.meetingDate, meetingDate) ||
                other.meetingDate == meetingDate) &&
            (identical(other.agenda, agenda) || other.agenda == agenda) &&
            const DeepCollectionEquality().equals(
              other._agendaList,
              _agendaList,
            ) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    deleteMeetingStatus,
    reviewMeetingStatus,
    const DeepCollectionEquality().hash(_reviewMeetingList),
    const DeepCollectionEquality().hash(_reviewMeetingFilterList),
    localStatusSelect,
    reviewMeetingSelect,
    initiativesStatus,
    const DeepCollectionEquality().hash(_initiativesList),
    initiativesSelect,
    projectStatus,
    const DeepCollectionEquality().hash(_projectList),
    projectSelect,
    attenUsersStatus,
    const DeepCollectionEquality().hash(_attenUsersList),
    const DeepCollectionEquality().hash(_attenUsersSelect),
    agendaStatus,
    const DeepCollectionEquality().hash(_getAgendaList),
    updateMeetingStatus,
    addMeetingStatus,
    meetingStatus,
    meetingName,
    meetingDate,
    agenda,
    const DeepCollectionEquality().hash(_agendaList),
    error,
  ]);

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeetingStateImplCopyWith<_$MeetingStateImpl> get copyWith =>
      __$$MeetingStateImplCopyWithImpl<_$MeetingStateImpl>(this, _$identity);
}

abstract class _MeetingState extends MeetingState {
  const factory _MeetingState({
    final RequestStatus deleteMeetingStatus,
    final RequestStatus reviewMeetingStatus,
    final List<ReviewMeetingModel?> reviewMeetingList,
    final List<ReviewMeetingModel?>? reviewMeetingFilterList,
    final LocalStatusModel? localStatusSelect,
    final ReviewMeetingModel? reviewMeetingSelect,
    final RequestStatus initiativesStatus,
    final List<InitiativesModel?> initiativesList,
    final InitiativesModel? initiativesSelect,
    final RequestStatus projectStatus,
    final List<ProjectsByInitiativesModel?> projectList,
    final ProjectsByInitiativesModel? projectSelect,
    final RequestStatus attenUsersStatus,
    final List<AttenUsersModel?> attenUsersList,
    final List<AttenUsersModel?> attenUsersSelect,
    final RequestStatus agendaStatus,
    final List<AgendaModel?> getAgendaList,
    final RequestStatus updateMeetingStatus,
    final RequestStatus addMeetingStatus,
    final int? meetingStatus,
    final String? meetingName,
    final String? meetingDate,
    final String? agenda,
    final List<String?> agendaList,
    final String? error,
  }) = _$MeetingStateImpl;
  const _MeetingState._() : super._();

  @override
  RequestStatus get deleteMeetingStatus;
  @override
  RequestStatus get reviewMeetingStatus;
  @override
  List<ReviewMeetingModel?> get reviewMeetingList;
  @override
  List<ReviewMeetingModel?>? get reviewMeetingFilterList;
  @override
  LocalStatusModel? get localStatusSelect;
  @override
  ReviewMeetingModel? get reviewMeetingSelect; // ========================================
  @override
  RequestStatus get initiativesStatus;
  @override
  List<InitiativesModel?> get initiativesList;
  @override
  InitiativesModel? get initiativesSelect; // ========================================
  @override
  RequestStatus get projectStatus;
  @override
  List<ProjectsByInitiativesModel?> get projectList;
  @override
  ProjectsByInitiativesModel? get projectSelect; // ========================================
  @override
  RequestStatus get attenUsersStatus;
  @override
  List<AttenUsersModel?> get attenUsersList;
  @override
  List<AttenUsersModel?> get attenUsersSelect; // ========================================
  @override
  RequestStatus get agendaStatus;
  @override
  List<AgendaModel?> get getAgendaList; // ========================================
  @override
  RequestStatus get updateMeetingStatus;
  @override
  RequestStatus get addMeetingStatus;
  @override
  int? get meetingStatus;
  @override
  String? get meetingName;
  @override
  String? get meetingDate;
  @override
  String? get agenda;
  @override
  List<String?> get agendaList; // ========================================
  @override
  String? get error;

  /// Create a copy of MeetingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingStateImplCopyWith<_$MeetingStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
