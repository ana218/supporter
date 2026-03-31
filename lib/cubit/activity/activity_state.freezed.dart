// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ActivityState {
  RequestStatus get activityStatus => throw _privateConstructorUsedError;
  RequestStatus get activityDesignStatus => throw _privateConstructorUsedError;
  RequestStatus get qcTicketStatus => throw _privateConstructorUsedError;
  RequestStatus get requirementStatus => throw _privateConstructorUsedError;
  RequestStatus get activityCommentsStatus =>
      throw _privateConstructorUsedError;
  RequestStatus get addActivityCommentStatus =>
      throw _privateConstructorUsedError;
  RequestStatus get addCommentStatus => throw _privateConstructorUsedError;
  RequestStatus get addActivityStatus => throw _privateConstructorUsedError;
  RequestStatus get updateStatus => throw _privateConstructorUsedError;
  RequestStatus get updateQcStatus =>
      throw _privateConstructorUsedError; // ========================================
  // 🔹 بيانات النماذج
  List<ActivityModel?> get listActivity => throw _privateConstructorUsedError;
  List<ActivityModel?>? get filterActivity =>
      throw _privateConstructorUsedError;
  CompletionModel? get filterCompletion => throw _privateConstructorUsedError;
  int? get activityType => throw _privateConstructorUsedError;
  ActivityModel? get activitySelected => throw _privateConstructorUsedError;
  List<CommentsModel?> get activityComments =>
      throw _privateConstructorUsedError;
  ActivityDesignModel? get activityDesign => throw _privateConstructorUsedError;
  QcTicketModel? get qcTicket => throw _privateConstructorUsedError;
  RequirementTicketModel? get requirement => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;
  ActivityTypeModel? get taskType => throw _privateConstructorUsedError;
  String? get subject => throw _privateConstructorUsedError;
  String? get dueDate => throw _privateConstructorUsedError;
  double? get expectedEffortDays => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityStateCopyWith<ActivityState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityStateCopyWith<$Res> {
  factory $ActivityStateCopyWith(
    ActivityState value,
    $Res Function(ActivityState) then,
  ) = _$ActivityStateCopyWithImpl<$Res, ActivityState>;
  @useResult
  $Res call({
    RequestStatus activityStatus,
    RequestStatus activityDesignStatus,
    RequestStatus qcTicketStatus,
    RequestStatus requirementStatus,
    RequestStatus activityCommentsStatus,
    RequestStatus addActivityCommentStatus,
    RequestStatus addCommentStatus,
    RequestStatus addActivityStatus,
    RequestStatus updateStatus,
    RequestStatus updateQcStatus,
    List<ActivityModel?> listActivity,
    List<ActivityModel?>? filterActivity,
    CompletionModel? filterCompletion,
    int? activityType,
    ActivityModel? activitySelected,
    List<CommentsModel?> activityComments,
    ActivityDesignModel? activityDesign,
    QcTicketModel? qcTicket,
    RequirementTicketModel? requirement,
    String? comment,
    ActivityTypeModel? taskType,
    String? subject,
    String? dueDate,
    double? expectedEffortDays,
    String? notes,
    String? error,
  });

  $ActivityModelCopyWith<$Res>? get activitySelected;
  $ActivityDesignModelCopyWith<$Res>? get activityDesign;
  $QcTicketModelCopyWith<$Res>? get qcTicket;
  $RequirementTicketModelCopyWith<$Res>? get requirement;
}

/// @nodoc
class _$ActivityStateCopyWithImpl<$Res, $Val extends ActivityState>
    implements $ActivityStateCopyWith<$Res> {
  _$ActivityStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityStatus = null,
    Object? activityDesignStatus = null,
    Object? qcTicketStatus = null,
    Object? requirementStatus = null,
    Object? activityCommentsStatus = null,
    Object? addActivityCommentStatus = null,
    Object? addCommentStatus = null,
    Object? addActivityStatus = null,
    Object? updateStatus = null,
    Object? updateQcStatus = null,
    Object? listActivity = null,
    Object? filterActivity = freezed,
    Object? filterCompletion = freezed,
    Object? activityType = freezed,
    Object? activitySelected = freezed,
    Object? activityComments = null,
    Object? activityDesign = freezed,
    Object? qcTicket = freezed,
    Object? requirement = freezed,
    Object? comment = freezed,
    Object? taskType = freezed,
    Object? subject = freezed,
    Object? dueDate = freezed,
    Object? expectedEffortDays = freezed,
    Object? notes = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _value.copyWith(
            activityStatus: null == activityStatus
                ? _value.activityStatus
                : activityStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            activityDesignStatus: null == activityDesignStatus
                ? _value.activityDesignStatus
                : activityDesignStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            qcTicketStatus: null == qcTicketStatus
                ? _value.qcTicketStatus
                : qcTicketStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            requirementStatus: null == requirementStatus
                ? _value.requirementStatus
                : requirementStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            activityCommentsStatus: null == activityCommentsStatus
                ? _value.activityCommentsStatus
                : activityCommentsStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            addActivityCommentStatus: null == addActivityCommentStatus
                ? _value.addActivityCommentStatus
                : addActivityCommentStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            addCommentStatus: null == addCommentStatus
                ? _value.addCommentStatus
                : addCommentStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            addActivityStatus: null == addActivityStatus
                ? _value.addActivityStatus
                : addActivityStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            updateStatus: null == updateStatus
                ? _value.updateStatus
                : updateStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            updateQcStatus: null == updateQcStatus
                ? _value.updateQcStatus
                : updateQcStatus // ignore: cast_nullable_to_non_nullable
                      as RequestStatus,
            listActivity: null == listActivity
                ? _value.listActivity
                : listActivity // ignore: cast_nullable_to_non_nullable
                      as List<ActivityModel?>,
            filterActivity: freezed == filterActivity
                ? _value.filterActivity
                : filterActivity // ignore: cast_nullable_to_non_nullable
                      as List<ActivityModel?>?,
            filterCompletion: freezed == filterCompletion
                ? _value.filterCompletion
                : filterCompletion // ignore: cast_nullable_to_non_nullable
                      as CompletionModel?,
            activityType: freezed == activityType
                ? _value.activityType
                : activityType // ignore: cast_nullable_to_non_nullable
                      as int?,
            activitySelected: freezed == activitySelected
                ? _value.activitySelected
                : activitySelected // ignore: cast_nullable_to_non_nullable
                      as ActivityModel?,
            activityComments: null == activityComments
                ? _value.activityComments
                : activityComments // ignore: cast_nullable_to_non_nullable
                      as List<CommentsModel?>,
            activityDesign: freezed == activityDesign
                ? _value.activityDesign
                : activityDesign // ignore: cast_nullable_to_non_nullable
                      as ActivityDesignModel?,
            qcTicket: freezed == qcTicket
                ? _value.qcTicket
                : qcTicket // ignore: cast_nullable_to_non_nullable
                      as QcTicketModel?,
            requirement: freezed == requirement
                ? _value.requirement
                : requirement // ignore: cast_nullable_to_non_nullable
                      as RequirementTicketModel?,
            comment: freezed == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String?,
            taskType: freezed == taskType
                ? _value.taskType
                : taskType // ignore: cast_nullable_to_non_nullable
                      as ActivityTypeModel?,
            subject: freezed == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String?,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            expectedEffortDays: freezed == expectedEffortDays
                ? _value.expectedEffortDays
                : expectedEffortDays // ignore: cast_nullable_to_non_nullable
                      as double?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            error: freezed == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityModelCopyWith<$Res>? get activitySelected {
    if (_value.activitySelected == null) {
      return null;
    }

    return $ActivityModelCopyWith<$Res>(_value.activitySelected!, (value) {
      return _then(_value.copyWith(activitySelected: value) as $Val);
    });
  }

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ActivityDesignModelCopyWith<$Res>? get activityDesign {
    if (_value.activityDesign == null) {
      return null;
    }

    return $ActivityDesignModelCopyWith<$Res>(_value.activityDesign!, (value) {
      return _then(_value.copyWith(activityDesign: value) as $Val);
    });
  }

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $QcTicketModelCopyWith<$Res>? get qcTicket {
    if (_value.qcTicket == null) {
      return null;
    }

    return $QcTicketModelCopyWith<$Res>(_value.qcTicket!, (value) {
      return _then(_value.copyWith(qcTicket: value) as $Val);
    });
  }

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RequirementTicketModelCopyWith<$Res>? get requirement {
    if (_value.requirement == null) {
      return null;
    }

    return $RequirementTicketModelCopyWith<$Res>(_value.requirement!, (value) {
      return _then(_value.copyWith(requirement: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ActivityStateImplCopyWith<$Res>
    implements $ActivityStateCopyWith<$Res> {
  factory _$$ActivityStateImplCopyWith(
    _$ActivityStateImpl value,
    $Res Function(_$ActivityStateImpl) then,
  ) = __$$ActivityStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestStatus activityStatus,
    RequestStatus activityDesignStatus,
    RequestStatus qcTicketStatus,
    RequestStatus requirementStatus,
    RequestStatus activityCommentsStatus,
    RequestStatus addActivityCommentStatus,
    RequestStatus addCommentStatus,
    RequestStatus addActivityStatus,
    RequestStatus updateStatus,
    RequestStatus updateQcStatus,
    List<ActivityModel?> listActivity,
    List<ActivityModel?>? filterActivity,
    CompletionModel? filterCompletion,
    int? activityType,
    ActivityModel? activitySelected,
    List<CommentsModel?> activityComments,
    ActivityDesignModel? activityDesign,
    QcTicketModel? qcTicket,
    RequirementTicketModel? requirement,
    String? comment,
    ActivityTypeModel? taskType,
    String? subject,
    String? dueDate,
    double? expectedEffortDays,
    String? notes,
    String? error,
  });

  @override
  $ActivityModelCopyWith<$Res>? get activitySelected;
  @override
  $ActivityDesignModelCopyWith<$Res>? get activityDesign;
  @override
  $QcTicketModelCopyWith<$Res>? get qcTicket;
  @override
  $RequirementTicketModelCopyWith<$Res>? get requirement;
}

/// @nodoc
class __$$ActivityStateImplCopyWithImpl<$Res>
    extends _$ActivityStateCopyWithImpl<$Res, _$ActivityStateImpl>
    implements _$$ActivityStateImplCopyWith<$Res> {
  __$$ActivityStateImplCopyWithImpl(
    _$ActivityStateImpl _value,
    $Res Function(_$ActivityStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityStatus = null,
    Object? activityDesignStatus = null,
    Object? qcTicketStatus = null,
    Object? requirementStatus = null,
    Object? activityCommentsStatus = null,
    Object? addActivityCommentStatus = null,
    Object? addCommentStatus = null,
    Object? addActivityStatus = null,
    Object? updateStatus = null,
    Object? updateQcStatus = null,
    Object? listActivity = null,
    Object? filterActivity = freezed,
    Object? filterCompletion = freezed,
    Object? activityType = freezed,
    Object? activitySelected = freezed,
    Object? activityComments = null,
    Object? activityDesign = freezed,
    Object? qcTicket = freezed,
    Object? requirement = freezed,
    Object? comment = freezed,
    Object? taskType = freezed,
    Object? subject = freezed,
    Object? dueDate = freezed,
    Object? expectedEffortDays = freezed,
    Object? notes = freezed,
    Object? error = freezed,
  }) {
    return _then(
      _$ActivityStateImpl(
        activityStatus: null == activityStatus
            ? _value.activityStatus
            : activityStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        activityDesignStatus: null == activityDesignStatus
            ? _value.activityDesignStatus
            : activityDesignStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        qcTicketStatus: null == qcTicketStatus
            ? _value.qcTicketStatus
            : qcTicketStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        requirementStatus: null == requirementStatus
            ? _value.requirementStatus
            : requirementStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        activityCommentsStatus: null == activityCommentsStatus
            ? _value.activityCommentsStatus
            : activityCommentsStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        addActivityCommentStatus: null == addActivityCommentStatus
            ? _value.addActivityCommentStatus
            : addActivityCommentStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        addCommentStatus: null == addCommentStatus
            ? _value.addCommentStatus
            : addCommentStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        addActivityStatus: null == addActivityStatus
            ? _value.addActivityStatus
            : addActivityStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        updateStatus: null == updateStatus
            ? _value.updateStatus
            : updateStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        updateQcStatus: null == updateQcStatus
            ? _value.updateQcStatus
            : updateQcStatus // ignore: cast_nullable_to_non_nullable
                  as RequestStatus,
        listActivity: null == listActivity
            ? _value._listActivity
            : listActivity // ignore: cast_nullable_to_non_nullable
                  as List<ActivityModel?>,
        filterActivity: freezed == filterActivity
            ? _value._filterActivity
            : filterActivity // ignore: cast_nullable_to_non_nullable
                  as List<ActivityModel?>?,
        filterCompletion: freezed == filterCompletion
            ? _value.filterCompletion
            : filterCompletion // ignore: cast_nullable_to_non_nullable
                  as CompletionModel?,
        activityType: freezed == activityType
            ? _value.activityType
            : activityType // ignore: cast_nullable_to_non_nullable
                  as int?,
        activitySelected: freezed == activitySelected
            ? _value.activitySelected
            : activitySelected // ignore: cast_nullable_to_non_nullable
                  as ActivityModel?,
        activityComments: null == activityComments
            ? _value._activityComments
            : activityComments // ignore: cast_nullable_to_non_nullable
                  as List<CommentsModel?>,
        activityDesign: freezed == activityDesign
            ? _value.activityDesign
            : activityDesign // ignore: cast_nullable_to_non_nullable
                  as ActivityDesignModel?,
        qcTicket: freezed == qcTicket
            ? _value.qcTicket
            : qcTicket // ignore: cast_nullable_to_non_nullable
                  as QcTicketModel?,
        requirement: freezed == requirement
            ? _value.requirement
            : requirement // ignore: cast_nullable_to_non_nullable
                  as RequirementTicketModel?,
        comment: freezed == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String?,
        taskType: freezed == taskType
            ? _value.taskType
            : taskType // ignore: cast_nullable_to_non_nullable
                  as ActivityTypeModel?,
        subject: freezed == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String?,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        expectedEffortDays: freezed == expectedEffortDays
            ? _value.expectedEffortDays
            : expectedEffortDays // ignore: cast_nullable_to_non_nullable
                  as double?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        error: freezed == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$ActivityStateImpl extends _ActivityState {
  const _$ActivityStateImpl({
    this.activityStatus = RequestStatus.initial,
    this.activityDesignStatus = RequestStatus.initial,
    this.qcTicketStatus = RequestStatus.initial,
    this.requirementStatus = RequestStatus.initial,
    this.activityCommentsStatus = RequestStatus.initial,
    this.addActivityCommentStatus = RequestStatus.initial,
    this.addCommentStatus = RequestStatus.initial,
    this.addActivityStatus = RequestStatus.initial,
    this.updateStatus = RequestStatus.initial,
    this.updateQcStatus = RequestStatus.initial,
    final List<ActivityModel?> listActivity = const [],
    final List<ActivityModel?>? filterActivity,
    this.filterCompletion,
    this.activityType,
    this.activitySelected,
    final List<CommentsModel?> activityComments = const [],
    this.activityDesign,
    this.qcTicket,
    this.requirement,
    this.comment,
    this.taskType,
    this.subject,
    this.dueDate,
    this.expectedEffortDays,
    this.notes,
    this.error,
  }) : _listActivity = listActivity,
       _filterActivity = filterActivity,
       _activityComments = activityComments,
       super._();

  @override
  @JsonKey()
  final RequestStatus activityStatus;
  @override
  @JsonKey()
  final RequestStatus activityDesignStatus;
  @override
  @JsonKey()
  final RequestStatus qcTicketStatus;
  @override
  @JsonKey()
  final RequestStatus requirementStatus;
  @override
  @JsonKey()
  final RequestStatus activityCommentsStatus;
  @override
  @JsonKey()
  final RequestStatus addActivityCommentStatus;
  @override
  @JsonKey()
  final RequestStatus addCommentStatus;
  @override
  @JsonKey()
  final RequestStatus addActivityStatus;
  @override
  @JsonKey()
  final RequestStatus updateStatus;
  @override
  @JsonKey()
  final RequestStatus updateQcStatus;
  // ========================================
  // 🔹 بيانات النماذج
  final List<ActivityModel?> _listActivity;
  // ========================================
  // 🔹 بيانات النماذج
  @override
  @JsonKey()
  List<ActivityModel?> get listActivity {
    if (_listActivity is EqualUnmodifiableListView) return _listActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_listActivity);
  }

  final List<ActivityModel?>? _filterActivity;
  @override
  List<ActivityModel?>? get filterActivity {
    final value = _filterActivity;
    if (value == null) return null;
    if (_filterActivity is EqualUnmodifiableListView) return _filterActivity;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final CompletionModel? filterCompletion;
  @override
  final int? activityType;
  @override
  final ActivityModel? activitySelected;
  final List<CommentsModel?> _activityComments;
  @override
  @JsonKey()
  List<CommentsModel?> get activityComments {
    if (_activityComments is EqualUnmodifiableListView)
      return _activityComments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activityComments);
  }

  @override
  final ActivityDesignModel? activityDesign;
  @override
  final QcTicketModel? qcTicket;
  @override
  final RequirementTicketModel? requirement;
  @override
  final String? comment;
  @override
  final ActivityTypeModel? taskType;
  @override
  final String? subject;
  @override
  final String? dueDate;
  @override
  final double? expectedEffortDays;
  @override
  final String? notes;
  @override
  final String? error;

  @override
  String toString() {
    return 'ActivityState(activityStatus: $activityStatus, activityDesignStatus: $activityDesignStatus, qcTicketStatus: $qcTicketStatus, requirementStatus: $requirementStatus, activityCommentsStatus: $activityCommentsStatus, addActivityCommentStatus: $addActivityCommentStatus, addCommentStatus: $addCommentStatus, addActivityStatus: $addActivityStatus, updateStatus: $updateStatus, updateQcStatus: $updateQcStatus, listActivity: $listActivity, filterActivity: $filterActivity, filterCompletion: $filterCompletion, activityType: $activityType, activitySelected: $activitySelected, activityComments: $activityComments, activityDesign: $activityDesign, qcTicket: $qcTicket, requirement: $requirement, comment: $comment, taskType: $taskType, subject: $subject, dueDate: $dueDate, expectedEffortDays: $expectedEffortDays, notes: $notes, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityStateImpl &&
            (identical(other.activityStatus, activityStatus) ||
                other.activityStatus == activityStatus) &&
            (identical(other.activityDesignStatus, activityDesignStatus) ||
                other.activityDesignStatus == activityDesignStatus) &&
            (identical(other.qcTicketStatus, qcTicketStatus) ||
                other.qcTicketStatus == qcTicketStatus) &&
            (identical(other.requirementStatus, requirementStatus) ||
                other.requirementStatus == requirementStatus) &&
            (identical(other.activityCommentsStatus, activityCommentsStatus) ||
                other.activityCommentsStatus == activityCommentsStatus) &&
            (identical(
                  other.addActivityCommentStatus,
                  addActivityCommentStatus,
                ) ||
                other.addActivityCommentStatus == addActivityCommentStatus) &&
            (identical(other.addCommentStatus, addCommentStatus) ||
                other.addCommentStatus == addCommentStatus) &&
            (identical(other.addActivityStatus, addActivityStatus) ||
                other.addActivityStatus == addActivityStatus) &&
            (identical(other.updateStatus, updateStatus) ||
                other.updateStatus == updateStatus) &&
            (identical(other.updateQcStatus, updateQcStatus) ||
                other.updateQcStatus == updateQcStatus) &&
            const DeepCollectionEquality().equals(
              other._listActivity,
              _listActivity,
            ) &&
            const DeepCollectionEquality().equals(
              other._filterActivity,
              _filterActivity,
            ) &&
            (identical(other.filterCompletion, filterCompletion) ||
                other.filterCompletion == filterCompletion) &&
            (identical(other.activityType, activityType) ||
                other.activityType == activityType) &&
            (identical(other.activitySelected, activitySelected) ||
                other.activitySelected == activitySelected) &&
            const DeepCollectionEquality().equals(
              other._activityComments,
              _activityComments,
            ) &&
            (identical(other.activityDesign, activityDesign) ||
                other.activityDesign == activityDesign) &&
            (identical(other.qcTicket, qcTicket) ||
                other.qcTicket == qcTicket) &&
            (identical(other.requirement, requirement) ||
                other.requirement == requirement) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.taskType, taskType) ||
                other.taskType == taskType) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.expectedEffortDays, expectedEffortDays) ||
                other.expectedEffortDays == expectedEffortDays) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    activityStatus,
    activityDesignStatus,
    qcTicketStatus,
    requirementStatus,
    activityCommentsStatus,
    addActivityCommentStatus,
    addCommentStatus,
    addActivityStatus,
    updateStatus,
    updateQcStatus,
    const DeepCollectionEquality().hash(_listActivity),
    const DeepCollectionEquality().hash(_filterActivity),
    filterCompletion,
    activityType,
    activitySelected,
    const DeepCollectionEquality().hash(_activityComments),
    activityDesign,
    qcTicket,
    requirement,
    comment,
    taskType,
    subject,
    dueDate,
    expectedEffortDays,
    notes,
    error,
  ]);

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityStateImplCopyWith<_$ActivityStateImpl> get copyWith =>
      __$$ActivityStateImplCopyWithImpl<_$ActivityStateImpl>(this, _$identity);
}

abstract class _ActivityState extends ActivityState {
  const factory _ActivityState({
    final RequestStatus activityStatus,
    final RequestStatus activityDesignStatus,
    final RequestStatus qcTicketStatus,
    final RequestStatus requirementStatus,
    final RequestStatus activityCommentsStatus,
    final RequestStatus addActivityCommentStatus,
    final RequestStatus addCommentStatus,
    final RequestStatus addActivityStatus,
    final RequestStatus updateStatus,
    final RequestStatus updateQcStatus,
    final List<ActivityModel?> listActivity,
    final List<ActivityModel?>? filterActivity,
    final CompletionModel? filterCompletion,
    final int? activityType,
    final ActivityModel? activitySelected,
    final List<CommentsModel?> activityComments,
    final ActivityDesignModel? activityDesign,
    final QcTicketModel? qcTicket,
    final RequirementTicketModel? requirement,
    final String? comment,
    final ActivityTypeModel? taskType,
    final String? subject,
    final String? dueDate,
    final double? expectedEffortDays,
    final String? notes,
    final String? error,
  }) = _$ActivityStateImpl;
  const _ActivityState._() : super._();

  @override
  RequestStatus get activityStatus;
  @override
  RequestStatus get activityDesignStatus;
  @override
  RequestStatus get qcTicketStatus;
  @override
  RequestStatus get requirementStatus;
  @override
  RequestStatus get activityCommentsStatus;
  @override
  RequestStatus get addActivityCommentStatus;
  @override
  RequestStatus get addCommentStatus;
  @override
  RequestStatus get addActivityStatus;
  @override
  RequestStatus get updateStatus;
  @override
  RequestStatus get updateQcStatus; // ========================================
  // 🔹 بيانات النماذج
  @override
  List<ActivityModel?> get listActivity;
  @override
  List<ActivityModel?>? get filterActivity;
  @override
  CompletionModel? get filterCompletion;
  @override
  int? get activityType;
  @override
  ActivityModel? get activitySelected;
  @override
  List<CommentsModel?> get activityComments;
  @override
  ActivityDesignModel? get activityDesign;
  @override
  QcTicketModel? get qcTicket;
  @override
  RequirementTicketModel? get requirement;
  @override
  String? get comment;
  @override
  ActivityTypeModel? get taskType;
  @override
  String? get subject;
  @override
  String? get dueDate;
  @override
  double? get expectedEffortDays;
  @override
  String? get notes;
  @override
  String? get error;

  /// Create a copy of ActivityState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityStateImplCopyWith<_$ActivityStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
