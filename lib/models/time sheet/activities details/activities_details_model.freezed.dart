// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activities_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ActivitiesDetailsModel _$ActivitiesDetailsModelFromJson(
  Map<String, dynamic> json,
) {
  return _ActivitiesDetailsModel.fromJson(json);
}

/// @nodoc
mixin _$ActivitiesDetailsModel {
  @JsonKey(name: 'activityId')
  int? get activityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'subject')
  String? get subject => throw _privateConstructorUsedError;
  @JsonKey(name: 'notes')
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(name: 'dueDate')
  DateTime? get dueDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'objectId')
  int? get objectId => throw _privateConstructorUsedError;
  @JsonKey(name: 'objectType')
  String? get objectType => throw _privateConstructorUsedError;
  @JsonKey(name: 'activityTypeId')
  int? get activityTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'assignee')
  String? get assignee => throw _privateConstructorUsedError;
  @JsonKey(name: 'creatorName')
  String? get creatorName => throw _privateConstructorUsedError;
  @JsonKey(name: 'assigneeName')
  String? get assigneeName => throw _privateConstructorUsedError;
  @JsonKey(name: 'asigneeFullName')
  String? get asigneeFullName => throw _privateConstructorUsedError;
  @JsonKey(name: 'organizationName')
  String? get organizationName => throw _privateConstructorUsedError;
  @JsonKey(name: 'dealName')
  String? get dealName => throw _privateConstructorUsedError;
  @JsonKey(name: 'personName')
  String? get personName => throw _privateConstructorUsedError;
  @JsonKey(name: 'activityTypeCode')
  String? get activityTypeCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingAgendaActivityId')
  int? get meetingAgendaActivityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'initiativeId')
  int? get initiativeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectId')
  int? get projectId => throw _privateConstructorUsedError;
  @JsonKey(name: 'initiativeType')
  String? get initiativeType => throw _privateConstructorUsedError;
  @JsonKey(name: 'expectedEffortDays')
  String? get expectedEffortDays => throw _privateConstructorUsedError;
  @JsonKey(name: 'qcTicketId')
  int? get qcTicketId => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentId')
  int? get componentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'requirementId')
  int? get requirementId => throw _privateConstructorUsedError;
  @JsonKey(name: 'doneDate')
  String? get doneDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillId')
  int? get skillId => throw _privateConstructorUsedError;
  @JsonKey(name: 'designId')
  int? get designId => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentDueDate')
  String? get componentDueDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'isNotifierSkill')
  String? get isNotifierSkill => throw _privateConstructorUsedError;

  /// Serializes this ActivitiesDetailsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivitiesDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivitiesDetailsModelCopyWith<ActivitiesDetailsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivitiesDetailsModelCopyWith<$Res> {
  factory $ActivitiesDetailsModelCopyWith(
    ActivitiesDetailsModel value,
    $Res Function(ActivitiesDetailsModel) then,
  ) = _$ActivitiesDetailsModelCopyWithImpl<$Res, ActivitiesDetailsModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'dueDate') DateTime? dueDate,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'objectId') int? objectId,
    @JsonKey(name: 'objectType') String? objectType,
    @JsonKey(name: 'activityTypeId') int? activityTypeId,
    @JsonKey(name: 'assignee') String? assignee,
    @JsonKey(name: 'creatorName') String? creatorName,
    @JsonKey(name: 'assigneeName') String? assigneeName,
    @JsonKey(name: 'asigneeFullName') String? asigneeFullName,
    @JsonKey(name: 'organizationName') String? organizationName,
    @JsonKey(name: 'dealName') String? dealName,
    @JsonKey(name: 'personName') String? personName,
    @JsonKey(name: 'activityTypeCode') String? activityTypeCode,
    @JsonKey(name: 'meetingAgendaActivityId') int? meetingAgendaActivityId,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'initiativeType') String? initiativeType,
    @JsonKey(name: 'expectedEffortDays') String? expectedEffortDays,
    @JsonKey(name: 'qcTicketId') int? qcTicketId,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'doneDate') String? doneDate,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'designId') int? designId,
    @JsonKey(name: 'componentDueDate') String? componentDueDate,
    @JsonKey(name: 'isNotifierSkill') String? isNotifierSkill,
  });
}

/// @nodoc
class _$ActivitiesDetailsModelCopyWithImpl<
  $Res,
  $Val extends ActivitiesDetailsModel
>
    implements $ActivitiesDetailsModelCopyWith<$Res> {
  _$ActivitiesDetailsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivitiesDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = freezed,
    Object? subject = freezed,
    Object? notes = freezed,
    Object? dueDate = freezed,
    Object? status = freezed,
    Object? objectId = freezed,
    Object? objectType = freezed,
    Object? activityTypeId = freezed,
    Object? assignee = freezed,
    Object? creatorName = freezed,
    Object? assigneeName = freezed,
    Object? asigneeFullName = freezed,
    Object? organizationName = freezed,
    Object? dealName = freezed,
    Object? personName = freezed,
    Object? activityTypeCode = freezed,
    Object? meetingAgendaActivityId = freezed,
    Object? initiativeId = freezed,
    Object? projectId = freezed,
    Object? initiativeType = freezed,
    Object? expectedEffortDays = freezed,
    Object? qcTicketId = freezed,
    Object? componentId = freezed,
    Object? requirementId = freezed,
    Object? doneDate = freezed,
    Object? skillId = freezed,
    Object? designId = freezed,
    Object? componentDueDate = freezed,
    Object? isNotifierSkill = freezed,
  }) {
    return _then(
      _value.copyWith(
            activityId: freezed == activityId
                ? _value.activityId
                : activityId // ignore: cast_nullable_to_non_nullable
                      as int?,
            subject: freezed == subject
                ? _value.subject
                : subject // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            dueDate: freezed == dueDate
                ? _value.dueDate
                : dueDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            objectId: freezed == objectId
                ? _value.objectId
                : objectId // ignore: cast_nullable_to_non_nullable
                      as int?,
            objectType: freezed == objectType
                ? _value.objectType
                : objectType // ignore: cast_nullable_to_non_nullable
                      as String?,
            activityTypeId: freezed == activityTypeId
                ? _value.activityTypeId
                : activityTypeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            assignee: freezed == assignee
                ? _value.assignee
                : assignee // ignore: cast_nullable_to_non_nullable
                      as String?,
            creatorName: freezed == creatorName
                ? _value.creatorName
                : creatorName // ignore: cast_nullable_to_non_nullable
                      as String?,
            assigneeName: freezed == assigneeName
                ? _value.assigneeName
                : assigneeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            asigneeFullName: freezed == asigneeFullName
                ? _value.asigneeFullName
                : asigneeFullName // ignore: cast_nullable_to_non_nullable
                      as String?,
            organizationName: freezed == organizationName
                ? _value.organizationName
                : organizationName // ignore: cast_nullable_to_non_nullable
                      as String?,
            dealName: freezed == dealName
                ? _value.dealName
                : dealName // ignore: cast_nullable_to_non_nullable
                      as String?,
            personName: freezed == personName
                ? _value.personName
                : personName // ignore: cast_nullable_to_non_nullable
                      as String?,
            activityTypeCode: freezed == activityTypeCode
                ? _value.activityTypeCode
                : activityTypeCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            meetingAgendaActivityId: freezed == meetingAgendaActivityId
                ? _value.meetingAgendaActivityId
                : meetingAgendaActivityId // ignore: cast_nullable_to_non_nullable
                      as int?,
            initiativeId: freezed == initiativeId
                ? _value.initiativeId
                : initiativeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            projectId: freezed == projectId
                ? _value.projectId
                : projectId // ignore: cast_nullable_to_non_nullable
                      as int?,
            initiativeType: freezed == initiativeType
                ? _value.initiativeType
                : initiativeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            expectedEffortDays: freezed == expectedEffortDays
                ? _value.expectedEffortDays
                : expectedEffortDays // ignore: cast_nullable_to_non_nullable
                      as String?,
            qcTicketId: freezed == qcTicketId
                ? _value.qcTicketId
                : qcTicketId // ignore: cast_nullable_to_non_nullable
                      as int?,
            componentId: freezed == componentId
                ? _value.componentId
                : componentId // ignore: cast_nullable_to_non_nullable
                      as int?,
            requirementId: freezed == requirementId
                ? _value.requirementId
                : requirementId // ignore: cast_nullable_to_non_nullable
                      as int?,
            doneDate: freezed == doneDate
                ? _value.doneDate
                : doneDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            skillId: freezed == skillId
                ? _value.skillId
                : skillId // ignore: cast_nullable_to_non_nullable
                      as int?,
            designId: freezed == designId
                ? _value.designId
                : designId // ignore: cast_nullable_to_non_nullable
                      as int?,
            componentDueDate: freezed == componentDueDate
                ? _value.componentDueDate
                : componentDueDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            isNotifierSkill: freezed == isNotifierSkill
                ? _value.isNotifierSkill
                : isNotifierSkill // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ActivitiesDetailsModelImplCopyWith<$Res>
    implements $ActivitiesDetailsModelCopyWith<$Res> {
  factory _$$ActivitiesDetailsModelImplCopyWith(
    _$ActivitiesDetailsModelImpl value,
    $Res Function(_$ActivitiesDetailsModelImpl) then,
  ) = __$$ActivitiesDetailsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'activityId') int? activityId,
    @JsonKey(name: 'subject') String? subject,
    @JsonKey(name: 'notes') String? notes,
    @JsonKey(name: 'dueDate') DateTime? dueDate,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'objectId') int? objectId,
    @JsonKey(name: 'objectType') String? objectType,
    @JsonKey(name: 'activityTypeId') int? activityTypeId,
    @JsonKey(name: 'assignee') String? assignee,
    @JsonKey(name: 'creatorName') String? creatorName,
    @JsonKey(name: 'assigneeName') String? assigneeName,
    @JsonKey(name: 'asigneeFullName') String? asigneeFullName,
    @JsonKey(name: 'organizationName') String? organizationName,
    @JsonKey(name: 'dealName') String? dealName,
    @JsonKey(name: 'personName') String? personName,
    @JsonKey(name: 'activityTypeCode') String? activityTypeCode,
    @JsonKey(name: 'meetingAgendaActivityId') int? meetingAgendaActivityId,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'initiativeType') String? initiativeType,
    @JsonKey(name: 'expectedEffortDays') String? expectedEffortDays,
    @JsonKey(name: 'qcTicketId') int? qcTicketId,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'doneDate') String? doneDate,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'designId') int? designId,
    @JsonKey(name: 'componentDueDate') String? componentDueDate,
    @JsonKey(name: 'isNotifierSkill') String? isNotifierSkill,
  });
}

/// @nodoc
class __$$ActivitiesDetailsModelImplCopyWithImpl<$Res>
    extends
        _$ActivitiesDetailsModelCopyWithImpl<$Res, _$ActivitiesDetailsModelImpl>
    implements _$$ActivitiesDetailsModelImplCopyWith<$Res> {
  __$$ActivitiesDetailsModelImplCopyWithImpl(
    _$ActivitiesDetailsModelImpl _value,
    $Res Function(_$ActivitiesDetailsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivitiesDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? activityId = freezed,
    Object? subject = freezed,
    Object? notes = freezed,
    Object? dueDate = freezed,
    Object? status = freezed,
    Object? objectId = freezed,
    Object? objectType = freezed,
    Object? activityTypeId = freezed,
    Object? assignee = freezed,
    Object? creatorName = freezed,
    Object? assigneeName = freezed,
    Object? asigneeFullName = freezed,
    Object? organizationName = freezed,
    Object? dealName = freezed,
    Object? personName = freezed,
    Object? activityTypeCode = freezed,
    Object? meetingAgendaActivityId = freezed,
    Object? initiativeId = freezed,
    Object? projectId = freezed,
    Object? initiativeType = freezed,
    Object? expectedEffortDays = freezed,
    Object? qcTicketId = freezed,
    Object? componentId = freezed,
    Object? requirementId = freezed,
    Object? doneDate = freezed,
    Object? skillId = freezed,
    Object? designId = freezed,
    Object? componentDueDate = freezed,
    Object? isNotifierSkill = freezed,
  }) {
    return _then(
      _$ActivitiesDetailsModelImpl(
        activityId: freezed == activityId
            ? _value.activityId
            : activityId // ignore: cast_nullable_to_non_nullable
                  as int?,
        subject: freezed == subject
            ? _value.subject
            : subject // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        dueDate: freezed == dueDate
            ? _value.dueDate
            : dueDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        objectId: freezed == objectId
            ? _value.objectId
            : objectId // ignore: cast_nullable_to_non_nullable
                  as int?,
        objectType: freezed == objectType
            ? _value.objectType
            : objectType // ignore: cast_nullable_to_non_nullable
                  as String?,
        activityTypeId: freezed == activityTypeId
            ? _value.activityTypeId
            : activityTypeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        assignee: freezed == assignee
            ? _value.assignee
            : assignee // ignore: cast_nullable_to_non_nullable
                  as String?,
        creatorName: freezed == creatorName
            ? _value.creatorName
            : creatorName // ignore: cast_nullable_to_non_nullable
                  as String?,
        assigneeName: freezed == assigneeName
            ? _value.assigneeName
            : assigneeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        asigneeFullName: freezed == asigneeFullName
            ? _value.asigneeFullName
            : asigneeFullName // ignore: cast_nullable_to_non_nullable
                  as String?,
        organizationName: freezed == organizationName
            ? _value.organizationName
            : organizationName // ignore: cast_nullable_to_non_nullable
                  as String?,
        dealName: freezed == dealName
            ? _value.dealName
            : dealName // ignore: cast_nullable_to_non_nullable
                  as String?,
        personName: freezed == personName
            ? _value.personName
            : personName // ignore: cast_nullable_to_non_nullable
                  as String?,
        activityTypeCode: freezed == activityTypeCode
            ? _value.activityTypeCode
            : activityTypeCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingAgendaActivityId: freezed == meetingAgendaActivityId
            ? _value.meetingAgendaActivityId
            : meetingAgendaActivityId // ignore: cast_nullable_to_non_nullable
                  as int?,
        initiativeId: freezed == initiativeId
            ? _value.initiativeId
            : initiativeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        projectId: freezed == projectId
            ? _value.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as int?,
        initiativeType: freezed == initiativeType
            ? _value.initiativeType
            : initiativeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        expectedEffortDays: freezed == expectedEffortDays
            ? _value.expectedEffortDays
            : expectedEffortDays // ignore: cast_nullable_to_non_nullable
                  as String?,
        qcTicketId: freezed == qcTicketId
            ? _value.qcTicketId
            : qcTicketId // ignore: cast_nullable_to_non_nullable
                  as int?,
        componentId: freezed == componentId
            ? _value.componentId
            : componentId // ignore: cast_nullable_to_non_nullable
                  as int?,
        requirementId: freezed == requirementId
            ? _value.requirementId
            : requirementId // ignore: cast_nullable_to_non_nullable
                  as int?,
        doneDate: freezed == doneDate
            ? _value.doneDate
            : doneDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        skillId: freezed == skillId
            ? _value.skillId
            : skillId // ignore: cast_nullable_to_non_nullable
                  as int?,
        designId: freezed == designId
            ? _value.designId
            : designId // ignore: cast_nullable_to_non_nullable
                  as int?,
        componentDueDate: freezed == componentDueDate
            ? _value.componentDueDate
            : componentDueDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        isNotifierSkill: freezed == isNotifierSkill
            ? _value.isNotifierSkill
            : isNotifierSkill // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ActivitiesDetailsModelImpl
    with DiagnosticableTreeMixin
    implements _ActivitiesDetailsModel {
  const _$ActivitiesDetailsModelImpl({
    @JsonKey(name: 'activityId') this.activityId,
    @JsonKey(name: 'subject') this.subject,
    @JsonKey(name: 'notes') this.notes,
    @JsonKey(name: 'dueDate') this.dueDate,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'objectId') this.objectId,
    @JsonKey(name: 'objectType') this.objectType,
    @JsonKey(name: 'activityTypeId') this.activityTypeId,
    @JsonKey(name: 'assignee') this.assignee,
    @JsonKey(name: 'creatorName') this.creatorName,
    @JsonKey(name: 'assigneeName') this.assigneeName,
    @JsonKey(name: 'asigneeFullName') this.asigneeFullName,
    @JsonKey(name: 'organizationName') this.organizationName,
    @JsonKey(name: 'dealName') this.dealName,
    @JsonKey(name: 'personName') this.personName,
    @JsonKey(name: 'activityTypeCode') this.activityTypeCode,
    @JsonKey(name: 'meetingAgendaActivityId') this.meetingAgendaActivityId,
    @JsonKey(name: 'initiativeId') this.initiativeId,
    @JsonKey(name: 'projectId') this.projectId,
    @JsonKey(name: 'initiativeType') this.initiativeType,
    @JsonKey(name: 'expectedEffortDays') this.expectedEffortDays,
    @JsonKey(name: 'qcTicketId') this.qcTicketId,
    @JsonKey(name: 'componentId') this.componentId,
    @JsonKey(name: 'requirementId') this.requirementId,
    @JsonKey(name: 'doneDate') this.doneDate,
    @JsonKey(name: 'skillId') this.skillId,
    @JsonKey(name: 'designId') this.designId,
    @JsonKey(name: 'componentDueDate') this.componentDueDate,
    @JsonKey(name: 'isNotifierSkill') this.isNotifierSkill,
  });

  factory _$ActivitiesDetailsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivitiesDetailsModelImplFromJson(json);

  @override
  @JsonKey(name: 'activityId')
  final int? activityId;
  @override
  @JsonKey(name: 'subject')
  final String? subject;
  @override
  @JsonKey(name: 'notes')
  final String? notes;
  @override
  @JsonKey(name: 'dueDate')
  final DateTime? dueDate;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'objectId')
  final int? objectId;
  @override
  @JsonKey(name: 'objectType')
  final String? objectType;
  @override
  @JsonKey(name: 'activityTypeId')
  final int? activityTypeId;
  @override
  @JsonKey(name: 'assignee')
  final String? assignee;
  @override
  @JsonKey(name: 'creatorName')
  final String? creatorName;
  @override
  @JsonKey(name: 'assigneeName')
  final String? assigneeName;
  @override
  @JsonKey(name: 'asigneeFullName')
  final String? asigneeFullName;
  @override
  @JsonKey(name: 'organizationName')
  final String? organizationName;
  @override
  @JsonKey(name: 'dealName')
  final String? dealName;
  @override
  @JsonKey(name: 'personName')
  final String? personName;
  @override
  @JsonKey(name: 'activityTypeCode')
  final String? activityTypeCode;
  @override
  @JsonKey(name: 'meetingAgendaActivityId')
  final int? meetingAgendaActivityId;
  @override
  @JsonKey(name: 'initiativeId')
  final int? initiativeId;
  @override
  @JsonKey(name: 'projectId')
  final int? projectId;
  @override
  @JsonKey(name: 'initiativeType')
  final String? initiativeType;
  @override
  @JsonKey(name: 'expectedEffortDays')
  final String? expectedEffortDays;
  @override
  @JsonKey(name: 'qcTicketId')
  final int? qcTicketId;
  @override
  @JsonKey(name: 'componentId')
  final int? componentId;
  @override
  @JsonKey(name: 'requirementId')
  final int? requirementId;
  @override
  @JsonKey(name: 'doneDate')
  final String? doneDate;
  @override
  @JsonKey(name: 'skillId')
  final int? skillId;
  @override
  @JsonKey(name: 'designId')
  final int? designId;
  @override
  @JsonKey(name: 'componentDueDate')
  final String? componentDueDate;
  @override
  @JsonKey(name: 'isNotifierSkill')
  final String? isNotifierSkill;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ActivitiesDetailsModel(activityId: $activityId, subject: $subject, notes: $notes, dueDate: $dueDate, status: $status, objectId: $objectId, objectType: $objectType, activityTypeId: $activityTypeId, assignee: $assignee, creatorName: $creatorName, assigneeName: $assigneeName, asigneeFullName: $asigneeFullName, organizationName: $organizationName, dealName: $dealName, personName: $personName, activityTypeCode: $activityTypeCode, meetingAgendaActivityId: $meetingAgendaActivityId, initiativeId: $initiativeId, projectId: $projectId, initiativeType: $initiativeType, expectedEffortDays: $expectedEffortDays, qcTicketId: $qcTicketId, componentId: $componentId, requirementId: $requirementId, doneDate: $doneDate, skillId: $skillId, designId: $designId, componentDueDate: $componentDueDate, isNotifierSkill: $isNotifierSkill)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ActivitiesDetailsModel'))
      ..add(DiagnosticsProperty('activityId', activityId))
      ..add(DiagnosticsProperty('subject', subject))
      ..add(DiagnosticsProperty('notes', notes))
      ..add(DiagnosticsProperty('dueDate', dueDate))
      ..add(DiagnosticsProperty('status', status))
      ..add(DiagnosticsProperty('objectId', objectId))
      ..add(DiagnosticsProperty('objectType', objectType))
      ..add(DiagnosticsProperty('activityTypeId', activityTypeId))
      ..add(DiagnosticsProperty('assignee', assignee))
      ..add(DiagnosticsProperty('creatorName', creatorName))
      ..add(DiagnosticsProperty('assigneeName', assigneeName))
      ..add(DiagnosticsProperty('asigneeFullName', asigneeFullName))
      ..add(DiagnosticsProperty('organizationName', organizationName))
      ..add(DiagnosticsProperty('dealName', dealName))
      ..add(DiagnosticsProperty('personName', personName))
      ..add(DiagnosticsProperty('activityTypeCode', activityTypeCode))
      ..add(
        DiagnosticsProperty('meetingAgendaActivityId', meetingAgendaActivityId),
      )
      ..add(DiagnosticsProperty('initiativeId', initiativeId))
      ..add(DiagnosticsProperty('projectId', projectId))
      ..add(DiagnosticsProperty('initiativeType', initiativeType))
      ..add(DiagnosticsProperty('expectedEffortDays', expectedEffortDays))
      ..add(DiagnosticsProperty('qcTicketId', qcTicketId))
      ..add(DiagnosticsProperty('componentId', componentId))
      ..add(DiagnosticsProperty('requirementId', requirementId))
      ..add(DiagnosticsProperty('doneDate', doneDate))
      ..add(DiagnosticsProperty('skillId', skillId))
      ..add(DiagnosticsProperty('designId', designId))
      ..add(DiagnosticsProperty('componentDueDate', componentDueDate))
      ..add(DiagnosticsProperty('isNotifierSkill', isNotifierSkill));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivitiesDetailsModelImpl &&
            (identical(other.activityId, activityId) ||
                other.activityId == activityId) &&
            (identical(other.subject, subject) || other.subject == subject) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.objectId, objectId) ||
                other.objectId == objectId) &&
            (identical(other.objectType, objectType) ||
                other.objectType == objectType) &&
            (identical(other.activityTypeId, activityTypeId) ||
                other.activityTypeId == activityTypeId) &&
            (identical(other.assignee, assignee) ||
                other.assignee == assignee) &&
            (identical(other.creatorName, creatorName) ||
                other.creatorName == creatorName) &&
            (identical(other.assigneeName, assigneeName) ||
                other.assigneeName == assigneeName) &&
            (identical(other.asigneeFullName, asigneeFullName) ||
                other.asigneeFullName == asigneeFullName) &&
            (identical(other.organizationName, organizationName) ||
                other.organizationName == organizationName) &&
            (identical(other.dealName, dealName) ||
                other.dealName == dealName) &&
            (identical(other.personName, personName) ||
                other.personName == personName) &&
            (identical(other.activityTypeCode, activityTypeCode) ||
                other.activityTypeCode == activityTypeCode) &&
            (identical(
                  other.meetingAgendaActivityId,
                  meetingAgendaActivityId,
                ) ||
                other.meetingAgendaActivityId == meetingAgendaActivityId) &&
            (identical(other.initiativeId, initiativeId) ||
                other.initiativeId == initiativeId) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.initiativeType, initiativeType) ||
                other.initiativeType == initiativeType) &&
            (identical(other.expectedEffortDays, expectedEffortDays) ||
                other.expectedEffortDays == expectedEffortDays) &&
            (identical(other.qcTicketId, qcTicketId) ||
                other.qcTicketId == qcTicketId) &&
            (identical(other.componentId, componentId) ||
                other.componentId == componentId) &&
            (identical(other.requirementId, requirementId) ||
                other.requirementId == requirementId) &&
            (identical(other.doneDate, doneDate) ||
                other.doneDate == doneDate) &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.designId, designId) ||
                other.designId == designId) &&
            (identical(other.componentDueDate, componentDueDate) ||
                other.componentDueDate == componentDueDate) &&
            (identical(other.isNotifierSkill, isNotifierSkill) ||
                other.isNotifierSkill == isNotifierSkill));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    activityId,
    subject,
    notes,
    dueDate,
    status,
    objectId,
    objectType,
    activityTypeId,
    assignee,
    creatorName,
    assigneeName,
    asigneeFullName,
    organizationName,
    dealName,
    personName,
    activityTypeCode,
    meetingAgendaActivityId,
    initiativeId,
    projectId,
    initiativeType,
    expectedEffortDays,
    qcTicketId,
    componentId,
    requirementId,
    doneDate,
    skillId,
    designId,
    componentDueDate,
    isNotifierSkill,
  ]);

  /// Create a copy of ActivitiesDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivitiesDetailsModelImplCopyWith<_$ActivitiesDetailsModelImpl>
  get copyWith =>
      __$$ActivitiesDetailsModelImplCopyWithImpl<_$ActivitiesDetailsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivitiesDetailsModelImplToJson(this);
  }
}

abstract class _ActivitiesDetailsModel implements ActivitiesDetailsModel {
  const factory _ActivitiesDetailsModel({
    @JsonKey(name: 'activityId') final int? activityId,
    @JsonKey(name: 'subject') final String? subject,
    @JsonKey(name: 'notes') final String? notes,
    @JsonKey(name: 'dueDate') final DateTime? dueDate,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'objectId') final int? objectId,
    @JsonKey(name: 'objectType') final String? objectType,
    @JsonKey(name: 'activityTypeId') final int? activityTypeId,
    @JsonKey(name: 'assignee') final String? assignee,
    @JsonKey(name: 'creatorName') final String? creatorName,
    @JsonKey(name: 'assigneeName') final String? assigneeName,
    @JsonKey(name: 'asigneeFullName') final String? asigneeFullName,
    @JsonKey(name: 'organizationName') final String? organizationName,
    @JsonKey(name: 'dealName') final String? dealName,
    @JsonKey(name: 'personName') final String? personName,
    @JsonKey(name: 'activityTypeCode') final String? activityTypeCode,
    @JsonKey(name: 'meetingAgendaActivityId')
    final int? meetingAgendaActivityId,
    @JsonKey(name: 'initiativeId') final int? initiativeId,
    @JsonKey(name: 'projectId') final int? projectId,
    @JsonKey(name: 'initiativeType') final String? initiativeType,
    @JsonKey(name: 'expectedEffortDays') final String? expectedEffortDays,
    @JsonKey(name: 'qcTicketId') final int? qcTicketId,
    @JsonKey(name: 'componentId') final int? componentId,
    @JsonKey(name: 'requirementId') final int? requirementId,
    @JsonKey(name: 'doneDate') final String? doneDate,
    @JsonKey(name: 'skillId') final int? skillId,
    @JsonKey(name: 'designId') final int? designId,
    @JsonKey(name: 'componentDueDate') final String? componentDueDate,
    @JsonKey(name: 'isNotifierSkill') final String? isNotifierSkill,
  }) = _$ActivitiesDetailsModelImpl;

  factory _ActivitiesDetailsModel.fromJson(Map<String, dynamic> json) =
      _$ActivitiesDetailsModelImpl.fromJson;

  @override
  @JsonKey(name: 'activityId')
  int? get activityId;
  @override
  @JsonKey(name: 'subject')
  String? get subject;
  @override
  @JsonKey(name: 'notes')
  String? get notes;
  @override
  @JsonKey(name: 'dueDate')
  DateTime? get dueDate;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'objectId')
  int? get objectId;
  @override
  @JsonKey(name: 'objectType')
  String? get objectType;
  @override
  @JsonKey(name: 'activityTypeId')
  int? get activityTypeId;
  @override
  @JsonKey(name: 'assignee')
  String? get assignee;
  @override
  @JsonKey(name: 'creatorName')
  String? get creatorName;
  @override
  @JsonKey(name: 'assigneeName')
  String? get assigneeName;
  @override
  @JsonKey(name: 'asigneeFullName')
  String? get asigneeFullName;
  @override
  @JsonKey(name: 'organizationName')
  String? get organizationName;
  @override
  @JsonKey(name: 'dealName')
  String? get dealName;
  @override
  @JsonKey(name: 'personName')
  String? get personName;
  @override
  @JsonKey(name: 'activityTypeCode')
  String? get activityTypeCode;
  @override
  @JsonKey(name: 'meetingAgendaActivityId')
  int? get meetingAgendaActivityId;
  @override
  @JsonKey(name: 'initiativeId')
  int? get initiativeId;
  @override
  @JsonKey(name: 'projectId')
  int? get projectId;
  @override
  @JsonKey(name: 'initiativeType')
  String? get initiativeType;
  @override
  @JsonKey(name: 'expectedEffortDays')
  String? get expectedEffortDays;
  @override
  @JsonKey(name: 'qcTicketId')
  int? get qcTicketId;
  @override
  @JsonKey(name: 'componentId')
  int? get componentId;
  @override
  @JsonKey(name: 'requirementId')
  int? get requirementId;
  @override
  @JsonKey(name: 'doneDate')
  String? get doneDate;
  @override
  @JsonKey(name: 'skillId')
  int? get skillId;
  @override
  @JsonKey(name: 'designId')
  int? get designId;
  @override
  @JsonKey(name: 'componentDueDate')
  String? get componentDueDate;
  @override
  @JsonKey(name: 'isNotifierSkill')
  String? get isNotifierSkill;

  /// Create a copy of ActivitiesDetailsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivitiesDetailsModelImplCopyWith<_$ActivitiesDetailsModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
