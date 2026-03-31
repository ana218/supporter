// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'qc_ticket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

QcTicketModel _$QcTicketModelFromJson(Map<String, dynamic> json) {
  return _QcTicketModel.fromJson(json);
}

/// @nodoc
mixin _$QcTicketModel {
  @JsonKey(name: 'qcTicketId')
  int? get qcTicketId => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketTitle')
  String? get ticketTitle => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentId')
  int? get componentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentName')
  String? get componentName => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketTypeId')
  int? get ticketTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'severity')
  String? get severity => throw _privateConstructorUsedError;
  @JsonKey(name: 'priority')
  String? get priority => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'requirementId')
  int? get requirementId => throw _privateConstructorUsedError;
  @JsonKey(name: 'requirementName')
  String? get requirementName => throw _privateConstructorUsedError;
  @JsonKey(name: 'assignee')
  int? get assignee => throw _privateConstructorUsedError;
  @JsonKey(name: 'userName')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'submissionDate')
  String? get submissionDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillId')
  int? get skillId => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillName')
  String? get skillName => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketType')
  String? get ticketType => throw _privateConstructorUsedError;
  @JsonKey(name: 'statusId')
  int? get statusId => throw _privateConstructorUsedError;
  @JsonKey(name: 'statusName')
  String? get statusName => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectId')
  int? get projectId => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectName')
  String? get projectName => throw _privateConstructorUsedError;
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'commentDTOS')
  List<CommentsModel?>? get commentDTOS => throw _privateConstructorUsedError;

  /// Serializes this QcTicketModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QcTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QcTicketModelCopyWith<QcTicketModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QcTicketModelCopyWith<$Res> {
  factory $QcTicketModelCopyWith(
    QcTicketModel value,
    $Res Function(QcTicketModel) then,
  ) = _$QcTicketModelCopyWithImpl<$Res, QcTicketModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'qcTicketId') int? qcTicketId,
    @JsonKey(name: 'ticketTitle') String? ticketTitle,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'ticketTypeId') int? ticketTypeId,
    @JsonKey(name: 'severity') String? severity,
    @JsonKey(name: 'priority') String? priority,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'requirementName') String? requirementName,
    @JsonKey(name: 'assignee') int? assignee,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'submissionDate') String? submissionDate,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'statusId') int? statusId,
    @JsonKey(name: 'statusName') String? statusName,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'projectName') String? projectName,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
    @JsonKey(name: 'commentDTOS') List<CommentsModel?>? commentDTOS,
  });
}

/// @nodoc
class _$QcTicketModelCopyWithImpl<$Res, $Val extends QcTicketModel>
    implements $QcTicketModelCopyWith<$Res> {
  _$QcTicketModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QcTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qcTicketId = freezed,
    Object? ticketTitle = freezed,
    Object? description = freezed,
    Object? componentId = freezed,
    Object? componentName = freezed,
    Object? ticketTypeId = freezed,
    Object? severity = freezed,
    Object? priority = freezed,
    Object? createdBy = freezed,
    Object? requirementId = freezed,
    Object? requirementName = freezed,
    Object? assignee = freezed,
    Object? userName = freezed,
    Object? submissionDate = freezed,
    Object? skillId = freezed,
    Object? skillName = freezed,
    Object? ticketType = freezed,
    Object? statusId = freezed,
    Object? statusName = freezed,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? attachmentDTOS = freezed,
    Object? commentDTOS = freezed,
  }) {
    return _then(
      _value.copyWith(
            qcTicketId: freezed == qcTicketId
                ? _value.qcTicketId
                : qcTicketId // ignore: cast_nullable_to_non_nullable
                      as int?,
            ticketTitle: freezed == ticketTitle
                ? _value.ticketTitle
                : ticketTitle // ignore: cast_nullable_to_non_nullable
                      as String?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            componentId: freezed == componentId
                ? _value.componentId
                : componentId // ignore: cast_nullable_to_non_nullable
                      as int?,
            componentName: freezed == componentName
                ? _value.componentName
                : componentName // ignore: cast_nullable_to_non_nullable
                      as String?,
            ticketTypeId: freezed == ticketTypeId
                ? _value.ticketTypeId
                : ticketTypeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            severity: freezed == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String?,
            priority: freezed == priority
                ? _value.priority
                : priority // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdBy: freezed == createdBy
                ? _value.createdBy
                : createdBy // ignore: cast_nullable_to_non_nullable
                      as String?,
            requirementId: freezed == requirementId
                ? _value.requirementId
                : requirementId // ignore: cast_nullable_to_non_nullable
                      as int?,
            requirementName: freezed == requirementName
                ? _value.requirementName
                : requirementName // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignee: freezed == assignee
                ? _value.assignee
                : assignee // ignore: cast_nullable_to_non_nullable
                      as int?,
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            submissionDate: freezed == submissionDate
                ? _value.submissionDate
                : submissionDate // ignore: cast_nullable_to_non_nullable
                      as String?,
            skillId: freezed == skillId
                ? _value.skillId
                : skillId // ignore: cast_nullable_to_non_nullable
                      as int?,
            skillName: freezed == skillName
                ? _value.skillName
                : skillName // ignore: cast_nullable_to_non_nullable
                      as String?,
            ticketType: freezed == ticketType
                ? _value.ticketType
                : ticketType // ignore: cast_nullable_to_non_nullable
                      as String?,
            statusId: freezed == statusId
                ? _value.statusId
                : statusId // ignore: cast_nullable_to_non_nullable
                      as int?,
            statusName: freezed == statusName
                ? _value.statusName
                : statusName // ignore: cast_nullable_to_non_nullable
                      as String?,
            projectId: freezed == projectId
                ? _value.projectId
                : projectId // ignore: cast_nullable_to_non_nullable
                      as int?,
            projectName: freezed == projectName
                ? _value.projectName
                : projectName // ignore: cast_nullable_to_non_nullable
                      as String?,
            attachmentDTOS: freezed == attachmentDTOS
                ? _value.attachmentDTOS
                : attachmentDTOS // ignore: cast_nullable_to_non_nullable
                      as List<AttachActivityModel?>?,
            commentDTOS: freezed == commentDTOS
                ? _value.commentDTOS
                : commentDTOS // ignore: cast_nullable_to_non_nullable
                      as List<CommentsModel?>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QcTicketModelImplCopyWith<$Res>
    implements $QcTicketModelCopyWith<$Res> {
  factory _$$QcTicketModelImplCopyWith(
    _$QcTicketModelImpl value,
    $Res Function(_$QcTicketModelImpl) then,
  ) = __$$QcTicketModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'qcTicketId') int? qcTicketId,
    @JsonKey(name: 'ticketTitle') String? ticketTitle,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'ticketTypeId') int? ticketTypeId,
    @JsonKey(name: 'severity') String? severity,
    @JsonKey(name: 'priority') String? priority,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'requirementName') String? requirementName,
    @JsonKey(name: 'assignee') int? assignee,
    @JsonKey(name: 'userName') String? userName,
    @JsonKey(name: 'submissionDate') String? submissionDate,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'statusId') int? statusId,
    @JsonKey(name: 'statusName') String? statusName,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'projectName') String? projectName,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
    @JsonKey(name: 'commentDTOS') List<CommentsModel?>? commentDTOS,
  });
}

/// @nodoc
class __$$QcTicketModelImplCopyWithImpl<$Res>
    extends _$QcTicketModelCopyWithImpl<$Res, _$QcTicketModelImpl>
    implements _$$QcTicketModelImplCopyWith<$Res> {
  __$$QcTicketModelImplCopyWithImpl(
    _$QcTicketModelImpl _value,
    $Res Function(_$QcTicketModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QcTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qcTicketId = freezed,
    Object? ticketTitle = freezed,
    Object? description = freezed,
    Object? componentId = freezed,
    Object? componentName = freezed,
    Object? ticketTypeId = freezed,
    Object? severity = freezed,
    Object? priority = freezed,
    Object? createdBy = freezed,
    Object? requirementId = freezed,
    Object? requirementName = freezed,
    Object? assignee = freezed,
    Object? userName = freezed,
    Object? submissionDate = freezed,
    Object? skillId = freezed,
    Object? skillName = freezed,
    Object? ticketType = freezed,
    Object? statusId = freezed,
    Object? statusName = freezed,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? attachmentDTOS = freezed,
    Object? commentDTOS = freezed,
  }) {
    return _then(
      _$QcTicketModelImpl(
        qcTicketId: freezed == qcTicketId
            ? _value.qcTicketId
            : qcTicketId // ignore: cast_nullable_to_non_nullable
                  as int?,
        ticketTitle: freezed == ticketTitle
            ? _value.ticketTitle
            : ticketTitle // ignore: cast_nullable_to_non_nullable
                  as String?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        componentId: freezed == componentId
            ? _value.componentId
            : componentId // ignore: cast_nullable_to_non_nullable
                  as int?,
        componentName: freezed == componentName
            ? _value.componentName
            : componentName // ignore: cast_nullable_to_non_nullable
                  as String?,
        ticketTypeId: freezed == ticketTypeId
            ? _value.ticketTypeId
            : ticketTypeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        severity: freezed == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String?,
        priority: freezed == priority
            ? _value.priority
            : priority // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdBy: freezed == createdBy
            ? _value.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String?,
        requirementId: freezed == requirementId
            ? _value.requirementId
            : requirementId // ignore: cast_nullable_to_non_nullable
                  as int?,
        requirementName: freezed == requirementName
            ? _value.requirementName
            : requirementName // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignee: freezed == assignee
            ? _value.assignee
            : assignee // ignore: cast_nullable_to_non_nullable
                  as int?,
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        submissionDate: freezed == submissionDate
            ? _value.submissionDate
            : submissionDate // ignore: cast_nullable_to_non_nullable
                  as String?,
        skillId: freezed == skillId
            ? _value.skillId
            : skillId // ignore: cast_nullable_to_non_nullable
                  as int?,
        skillName: freezed == skillName
            ? _value.skillName
            : skillName // ignore: cast_nullable_to_non_nullable
                  as String?,
        ticketType: freezed == ticketType
            ? _value.ticketType
            : ticketType // ignore: cast_nullable_to_non_nullable
                  as String?,
        statusId: freezed == statusId
            ? _value.statusId
            : statusId // ignore: cast_nullable_to_non_nullable
                  as int?,
        statusName: freezed == statusName
            ? _value.statusName
            : statusName // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _value.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as int?,
        projectName: freezed == projectName
            ? _value.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentDTOS: freezed == attachmentDTOS
            ? _value._attachmentDTOS
            : attachmentDTOS // ignore: cast_nullable_to_non_nullable
                  as List<AttachActivityModel?>?,
        commentDTOS: freezed == commentDTOS
            ? _value._commentDTOS
            : commentDTOS // ignore: cast_nullable_to_non_nullable
                  as List<CommentsModel?>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$QcTicketModelImpl
    with DiagnosticableTreeMixin
    implements _QcTicketModel {
  const _$QcTicketModelImpl({
    @JsonKey(name: 'qcTicketId') this.qcTicketId,
    @JsonKey(name: 'ticketTitle') this.ticketTitle,
    @JsonKey(name: 'description') this.description,
    @JsonKey(name: 'componentId') this.componentId,
    @JsonKey(name: 'componentName') this.componentName,
    @JsonKey(name: 'ticketTypeId') this.ticketTypeId,
    @JsonKey(name: 'severity') this.severity,
    @JsonKey(name: 'priority') this.priority,
    @JsonKey(name: 'createdBy') this.createdBy,
    @JsonKey(name: 'requirementId') this.requirementId,
    @JsonKey(name: 'requirementName') this.requirementName,
    @JsonKey(name: 'assignee') this.assignee,
    @JsonKey(name: 'userName') this.userName,
    @JsonKey(name: 'submissionDate') this.submissionDate,
    @JsonKey(name: 'skillId') this.skillId,
    @JsonKey(name: 'skillName') this.skillName,
    @JsonKey(name: 'ticketType') this.ticketType,
    @JsonKey(name: 'statusId') this.statusId,
    @JsonKey(name: 'statusName') this.statusName,
    @JsonKey(name: 'projectId') this.projectId,
    @JsonKey(name: 'projectName') this.projectName,
    @JsonKey(name: 'attachmentDTOS')
    final List<AttachActivityModel?>? attachmentDTOS,
    @JsonKey(name: 'commentDTOS') final List<CommentsModel?>? commentDTOS,
  }) : _attachmentDTOS = attachmentDTOS,
       _commentDTOS = commentDTOS;

  factory _$QcTicketModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$QcTicketModelImplFromJson(json);

  @override
  @JsonKey(name: 'qcTicketId')
  final int? qcTicketId;
  @override
  @JsonKey(name: 'ticketTitle')
  final String? ticketTitle;
  @override
  @JsonKey(name: 'description')
  final String? description;
  @override
  @JsonKey(name: 'componentId')
  final int? componentId;
  @override
  @JsonKey(name: 'componentName')
  final String? componentName;
  @override
  @JsonKey(name: 'ticketTypeId')
  final int? ticketTypeId;
  @override
  @JsonKey(name: 'severity')
  final String? severity;
  @override
  @JsonKey(name: 'priority')
  final String? priority;
  @override
  @JsonKey(name: 'createdBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'requirementId')
  final int? requirementId;
  @override
  @JsonKey(name: 'requirementName')
  final String? requirementName;
  @override
  @JsonKey(name: 'assignee')
  final int? assignee;
  @override
  @JsonKey(name: 'userName')
  final String? userName;
  @override
  @JsonKey(name: 'submissionDate')
  final String? submissionDate;
  @override
  @JsonKey(name: 'skillId')
  final int? skillId;
  @override
  @JsonKey(name: 'skillName')
  final String? skillName;
  @override
  @JsonKey(name: 'ticketType')
  final String? ticketType;
  @override
  @JsonKey(name: 'statusId')
  final int? statusId;
  @override
  @JsonKey(name: 'statusName')
  final String? statusName;
  @override
  @JsonKey(name: 'projectId')
  final int? projectId;
  @override
  @JsonKey(name: 'projectName')
  final String? projectName;
  final List<AttachActivityModel?>? _attachmentDTOS;
  @override
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS {
    final value = _attachmentDTOS;
    if (value == null) return null;
    if (_attachmentDTOS is EqualUnmodifiableListView) return _attachmentDTOS;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<CommentsModel?>? _commentDTOS;
  @override
  @JsonKey(name: 'commentDTOS')
  List<CommentsModel?>? get commentDTOS {
    final value = _commentDTOS;
    if (value == null) return null;
    if (_commentDTOS is EqualUnmodifiableListView) return _commentDTOS;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'QcTicketModel(qcTicketId: $qcTicketId, ticketTitle: $ticketTitle, description: $description, componentId: $componentId, componentName: $componentName, ticketTypeId: $ticketTypeId, severity: $severity, priority: $priority, createdBy: $createdBy, requirementId: $requirementId, requirementName: $requirementName, assignee: $assignee, userName: $userName, submissionDate: $submissionDate, skillId: $skillId, skillName: $skillName, ticketType: $ticketType, statusId: $statusId, statusName: $statusName, projectId: $projectId, projectName: $projectName, attachmentDTOS: $attachmentDTOS, commentDTOS: $commentDTOS)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'QcTicketModel'))
      ..add(DiagnosticsProperty('qcTicketId', qcTicketId))
      ..add(DiagnosticsProperty('ticketTitle', ticketTitle))
      ..add(DiagnosticsProperty('description', description))
      ..add(DiagnosticsProperty('componentId', componentId))
      ..add(DiagnosticsProperty('componentName', componentName))
      ..add(DiagnosticsProperty('ticketTypeId', ticketTypeId))
      ..add(DiagnosticsProperty('severity', severity))
      ..add(DiagnosticsProperty('priority', priority))
      ..add(DiagnosticsProperty('createdBy', createdBy))
      ..add(DiagnosticsProperty('requirementId', requirementId))
      ..add(DiagnosticsProperty('requirementName', requirementName))
      ..add(DiagnosticsProperty('assignee', assignee))
      ..add(DiagnosticsProperty('userName', userName))
      ..add(DiagnosticsProperty('submissionDate', submissionDate))
      ..add(DiagnosticsProperty('skillId', skillId))
      ..add(DiagnosticsProperty('skillName', skillName))
      ..add(DiagnosticsProperty('ticketType', ticketType))
      ..add(DiagnosticsProperty('statusId', statusId))
      ..add(DiagnosticsProperty('statusName', statusName))
      ..add(DiagnosticsProperty('projectId', projectId))
      ..add(DiagnosticsProperty('projectName', projectName))
      ..add(DiagnosticsProperty('attachmentDTOS', attachmentDTOS))
      ..add(DiagnosticsProperty('commentDTOS', commentDTOS));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QcTicketModelImpl &&
            (identical(other.qcTicketId, qcTicketId) ||
                other.qcTicketId == qcTicketId) &&
            (identical(other.ticketTitle, ticketTitle) ||
                other.ticketTitle == ticketTitle) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.componentId, componentId) ||
                other.componentId == componentId) &&
            (identical(other.componentName, componentName) ||
                other.componentName == componentName) &&
            (identical(other.ticketTypeId, ticketTypeId) ||
                other.ticketTypeId == ticketTypeId) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.requirementId, requirementId) ||
                other.requirementId == requirementId) &&
            (identical(other.requirementName, requirementName) ||
                other.requirementName == requirementName) &&
            (identical(other.assignee, assignee) ||
                other.assignee == assignee) &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.submissionDate, submissionDate) ||
                other.submissionDate == submissionDate) &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.ticketType, ticketType) ||
                other.ticketType == ticketType) &&
            (identical(other.statusId, statusId) ||
                other.statusId == statusId) &&
            (identical(other.statusName, statusName) ||
                other.statusName == statusName) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            const DeepCollectionEquality().equals(
              other._attachmentDTOS,
              _attachmentDTOS,
            ) &&
            const DeepCollectionEquality().equals(
              other._commentDTOS,
              _commentDTOS,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    qcTicketId,
    ticketTitle,
    description,
    componentId,
    componentName,
    ticketTypeId,
    severity,
    priority,
    createdBy,
    requirementId,
    requirementName,
    assignee,
    userName,
    submissionDate,
    skillId,
    skillName,
    ticketType,
    statusId,
    statusName,
    projectId,
    projectName,
    const DeepCollectionEquality().hash(_attachmentDTOS),
    const DeepCollectionEquality().hash(_commentDTOS),
  ]);

  /// Create a copy of QcTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QcTicketModelImplCopyWith<_$QcTicketModelImpl> get copyWith =>
      __$$QcTicketModelImplCopyWithImpl<_$QcTicketModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QcTicketModelImplToJson(this);
  }
}

abstract class _QcTicketModel implements QcTicketModel {
  const factory _QcTicketModel({
    @JsonKey(name: 'qcTicketId') final int? qcTicketId,
    @JsonKey(name: 'ticketTitle') final String? ticketTitle,
    @JsonKey(name: 'description') final String? description,
    @JsonKey(name: 'componentId') final int? componentId,
    @JsonKey(name: 'componentName') final String? componentName,
    @JsonKey(name: 'ticketTypeId') final int? ticketTypeId,
    @JsonKey(name: 'severity') final String? severity,
    @JsonKey(name: 'priority') final String? priority,
    @JsonKey(name: 'createdBy') final String? createdBy,
    @JsonKey(name: 'requirementId') final int? requirementId,
    @JsonKey(name: 'requirementName') final String? requirementName,
    @JsonKey(name: 'assignee') final int? assignee,
    @JsonKey(name: 'userName') final String? userName,
    @JsonKey(name: 'submissionDate') final String? submissionDate,
    @JsonKey(name: 'skillId') final int? skillId,
    @JsonKey(name: 'skillName') final String? skillName,
    @JsonKey(name: 'ticketType') final String? ticketType,
    @JsonKey(name: 'statusId') final int? statusId,
    @JsonKey(name: 'statusName') final String? statusName,
    @JsonKey(name: 'projectId') final int? projectId,
    @JsonKey(name: 'projectName') final String? projectName,
    @JsonKey(name: 'attachmentDTOS')
    final List<AttachActivityModel?>? attachmentDTOS,
    @JsonKey(name: 'commentDTOS') final List<CommentsModel?>? commentDTOS,
  }) = _$QcTicketModelImpl;

  factory _QcTicketModel.fromJson(Map<String, dynamic> json) =
      _$QcTicketModelImpl.fromJson;

  @override
  @JsonKey(name: 'qcTicketId')
  int? get qcTicketId;
  @override
  @JsonKey(name: 'ticketTitle')
  String? get ticketTitle;
  @override
  @JsonKey(name: 'description')
  String? get description;
  @override
  @JsonKey(name: 'componentId')
  int? get componentId;
  @override
  @JsonKey(name: 'componentName')
  String? get componentName;
  @override
  @JsonKey(name: 'ticketTypeId')
  int? get ticketTypeId;
  @override
  @JsonKey(name: 'severity')
  String? get severity;
  @override
  @JsonKey(name: 'priority')
  String? get priority;
  @override
  @JsonKey(name: 'createdBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'requirementId')
  int? get requirementId;
  @override
  @JsonKey(name: 'requirementName')
  String? get requirementName;
  @override
  @JsonKey(name: 'assignee')
  int? get assignee;
  @override
  @JsonKey(name: 'userName')
  String? get userName;
  @override
  @JsonKey(name: 'submissionDate')
  String? get submissionDate;
  @override
  @JsonKey(name: 'skillId')
  int? get skillId;
  @override
  @JsonKey(name: 'skillName')
  String? get skillName;
  @override
  @JsonKey(name: 'ticketType')
  String? get ticketType;
  @override
  @JsonKey(name: 'statusId')
  int? get statusId;
  @override
  @JsonKey(name: 'statusName')
  String? get statusName;
  @override
  @JsonKey(name: 'projectId')
  int? get projectId;
  @override
  @JsonKey(name: 'projectName')
  String? get projectName;
  @override
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS;
  @override
  @JsonKey(name: 'commentDTOS')
  List<CommentsModel?>? get commentDTOS;

  /// Create a copy of QcTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QcTicketModelImplCopyWith<_$QcTicketModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
