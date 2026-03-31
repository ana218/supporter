// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_meeting_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReviewMeetingModel _$ReviewMeetingModelFromJson(Map<String, dynamic> json) {
  return _ReviewMeetingModel.fromJson(json);
}

/// @nodoc
mixin _$ReviewMeetingModel {
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingName')
  String? get meetingName => throw _privateConstructorUsedError;
  @JsonKey(name: 'assignAttendees')
  List<AttenUsersModel?>? get assignAttendees =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingAgenda')
  dynamic get meetingAgenda => throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingFlag')
  String? get meetingFlag => throw _privateConstructorUsedError;
  @JsonKey(name: 'initiativeId')
  int? get initiativeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'initiativeName')
  String? get initiativeName => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectId')
  int? get projectId => throw _privateConstructorUsedError;
  @JsonKey(name: 'projectName')
  String? get projectName => throw _privateConstructorUsedError;
  @JsonKey(name: 'meetingDate')
  String? get meetingDate => throw _privateConstructorUsedError;

  /// Serializes this ReviewMeetingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReviewMeetingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReviewMeetingModelCopyWith<ReviewMeetingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReviewMeetingModelCopyWith<$Res> {
  factory $ReviewMeetingModelCopyWith(
    ReviewMeetingModel value,
    $Res Function(ReviewMeetingModel) then,
  ) = _$ReviewMeetingModelCopyWithImpl<$Res, ReviewMeetingModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'meetingName') String? meetingName,
    @JsonKey(name: 'assignAttendees') List<AttenUsersModel?>? assignAttendees,
    @JsonKey(name: 'meetingAgenda') dynamic meetingAgenda,
    @JsonKey(name: 'meetingFlag') String? meetingFlag,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'initiativeName') String? initiativeName,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'projectName') String? projectName,
    @JsonKey(name: 'meetingDate') String? meetingDate,
  });
}

/// @nodoc
class _$ReviewMeetingModelCopyWithImpl<$Res, $Val extends ReviewMeetingModel>
    implements $ReviewMeetingModelCopyWith<$Res> {
  _$ReviewMeetingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReviewMeetingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? meetingName = freezed,
    Object? assignAttendees = freezed,
    Object? meetingAgenda = freezed,
    Object? meetingFlag = freezed,
    Object? initiativeId = freezed,
    Object? initiativeName = freezed,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? meetingDate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            meetingName: freezed == meetingName
                ? _value.meetingName
                : meetingName // ignore: cast_nullable_to_non_nullable
                      as String?,
            assignAttendees: freezed == assignAttendees
                ? _value.assignAttendees
                : assignAttendees // ignore: cast_nullable_to_non_nullable
                      as List<AttenUsersModel?>?,
            meetingAgenda: freezed == meetingAgenda
                ? _value.meetingAgenda
                : meetingAgenda // ignore: cast_nullable_to_non_nullable
                      as dynamic,
            meetingFlag: freezed == meetingFlag
                ? _value.meetingFlag
                : meetingFlag // ignore: cast_nullable_to_non_nullable
                      as String?,
            initiativeId: freezed == initiativeId
                ? _value.initiativeId
                : initiativeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            initiativeName: freezed == initiativeName
                ? _value.initiativeName
                : initiativeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            projectId: freezed == projectId
                ? _value.projectId
                : projectId // ignore: cast_nullable_to_non_nullable
                      as int?,
            projectName: freezed == projectName
                ? _value.projectName
                : projectName // ignore: cast_nullable_to_non_nullable
                      as String?,
            meetingDate: freezed == meetingDate
                ? _value.meetingDate
                : meetingDate // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReviewMeetingModelImplCopyWith<$Res>
    implements $ReviewMeetingModelCopyWith<$Res> {
  factory _$$ReviewMeetingModelImplCopyWith(
    _$ReviewMeetingModelImpl value,
    $Res Function(_$ReviewMeetingModelImpl) then,
  ) = __$$ReviewMeetingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'id') int? id,
    @JsonKey(name: 'meetingName') String? meetingName,
    @JsonKey(name: 'assignAttendees') List<AttenUsersModel?>? assignAttendees,
    @JsonKey(name: 'meetingAgenda') dynamic meetingAgenda,
    @JsonKey(name: 'meetingFlag') String? meetingFlag,
    @JsonKey(name: 'initiativeId') int? initiativeId,
    @JsonKey(name: 'initiativeName') String? initiativeName,
    @JsonKey(name: 'projectId') int? projectId,
    @JsonKey(name: 'projectName') String? projectName,
    @JsonKey(name: 'meetingDate') String? meetingDate,
  });
}

/// @nodoc
class __$$ReviewMeetingModelImplCopyWithImpl<$Res>
    extends _$ReviewMeetingModelCopyWithImpl<$Res, _$ReviewMeetingModelImpl>
    implements _$$ReviewMeetingModelImplCopyWith<$Res> {
  __$$ReviewMeetingModelImplCopyWithImpl(
    _$ReviewMeetingModelImpl _value,
    $Res Function(_$ReviewMeetingModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReviewMeetingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? meetingName = freezed,
    Object? assignAttendees = freezed,
    Object? meetingAgenda = freezed,
    Object? meetingFlag = freezed,
    Object? initiativeId = freezed,
    Object? initiativeName = freezed,
    Object? projectId = freezed,
    Object? projectName = freezed,
    Object? meetingDate = freezed,
  }) {
    return _then(
      _$ReviewMeetingModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        meetingName: freezed == meetingName
            ? _value.meetingName
            : meetingName // ignore: cast_nullable_to_non_nullable
                  as String?,
        assignAttendees: freezed == assignAttendees
            ? _value._assignAttendees
            : assignAttendees // ignore: cast_nullable_to_non_nullable
                  as List<AttenUsersModel?>?,
        meetingAgenda: freezed == meetingAgenda
            ? _value.meetingAgenda
            : meetingAgenda // ignore: cast_nullable_to_non_nullable
                  as dynamic,
        meetingFlag: freezed == meetingFlag
            ? _value.meetingFlag
            : meetingFlag // ignore: cast_nullable_to_non_nullable
                  as String?,
        initiativeId: freezed == initiativeId
            ? _value.initiativeId
            : initiativeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        initiativeName: freezed == initiativeName
            ? _value.initiativeName
            : initiativeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        projectId: freezed == projectId
            ? _value.projectId
            : projectId // ignore: cast_nullable_to_non_nullable
                  as int?,
        projectName: freezed == projectName
            ? _value.projectName
            : projectName // ignore: cast_nullable_to_non_nullable
                  as String?,
        meetingDate: freezed == meetingDate
            ? _value.meetingDate
            : meetingDate // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ReviewMeetingModelImpl
    with DiagnosticableTreeMixin
    implements _ReviewMeetingModel {
  const _$ReviewMeetingModelImpl({
    @JsonKey(name: 'id') this.id,
    @JsonKey(name: 'meetingName') this.meetingName,
    @JsonKey(name: 'assignAttendees')
    final List<AttenUsersModel?>? assignAttendees,
    @JsonKey(name: 'meetingAgenda') this.meetingAgenda,
    @JsonKey(name: 'meetingFlag') this.meetingFlag,
    @JsonKey(name: 'initiativeId') this.initiativeId,
    @JsonKey(name: 'initiativeName') this.initiativeName,
    @JsonKey(name: 'projectId') this.projectId,
    @JsonKey(name: 'projectName') this.projectName,
    @JsonKey(name: 'meetingDate') this.meetingDate,
  }) : _assignAttendees = assignAttendees;

  factory _$ReviewMeetingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReviewMeetingModelImplFromJson(json);

  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'meetingName')
  final String? meetingName;
  final List<AttenUsersModel?>? _assignAttendees;
  @override
  @JsonKey(name: 'assignAttendees')
  List<AttenUsersModel?>? get assignAttendees {
    final value = _assignAttendees;
    if (value == null) return null;
    if (_assignAttendees is EqualUnmodifiableListView) return _assignAttendees;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'meetingAgenda')
  final dynamic meetingAgenda;
  @override
  @JsonKey(name: 'meetingFlag')
  final String? meetingFlag;
  @override
  @JsonKey(name: 'initiativeId')
  final int? initiativeId;
  @override
  @JsonKey(name: 'initiativeName')
  final String? initiativeName;
  @override
  @JsonKey(name: 'projectId')
  final int? projectId;
  @override
  @JsonKey(name: 'projectName')
  final String? projectName;
  @override
  @JsonKey(name: 'meetingDate')
  final String? meetingDate;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'ReviewMeetingModel(id: $id, meetingName: $meetingName, assignAttendees: $assignAttendees, meetingAgenda: $meetingAgenda, meetingFlag: $meetingFlag, initiativeId: $initiativeId, initiativeName: $initiativeName, projectId: $projectId, projectName: $projectName, meetingDate: $meetingDate)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ReviewMeetingModel'))
      ..add(DiagnosticsProperty('id', id))
      ..add(DiagnosticsProperty('meetingName', meetingName))
      ..add(DiagnosticsProperty('assignAttendees', assignAttendees))
      ..add(DiagnosticsProperty('meetingAgenda', meetingAgenda))
      ..add(DiagnosticsProperty('meetingFlag', meetingFlag))
      ..add(DiagnosticsProperty('initiativeId', initiativeId))
      ..add(DiagnosticsProperty('initiativeName', initiativeName))
      ..add(DiagnosticsProperty('projectId', projectId))
      ..add(DiagnosticsProperty('projectName', projectName))
      ..add(DiagnosticsProperty('meetingDate', meetingDate));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReviewMeetingModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meetingName, meetingName) ||
                other.meetingName == meetingName) &&
            const DeepCollectionEquality().equals(
              other._assignAttendees,
              _assignAttendees,
            ) &&
            const DeepCollectionEquality().equals(
              other.meetingAgenda,
              meetingAgenda,
            ) &&
            (identical(other.meetingFlag, meetingFlag) ||
                other.meetingFlag == meetingFlag) &&
            (identical(other.initiativeId, initiativeId) ||
                other.initiativeId == initiativeId) &&
            (identical(other.initiativeName, initiativeName) ||
                other.initiativeName == initiativeName) &&
            (identical(other.projectId, projectId) ||
                other.projectId == projectId) &&
            (identical(other.projectName, projectName) ||
                other.projectName == projectName) &&
            (identical(other.meetingDate, meetingDate) ||
                other.meetingDate == meetingDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    meetingName,
    const DeepCollectionEquality().hash(_assignAttendees),
    const DeepCollectionEquality().hash(meetingAgenda),
    meetingFlag,
    initiativeId,
    initiativeName,
    projectId,
    projectName,
    meetingDate,
  );

  /// Create a copy of ReviewMeetingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReviewMeetingModelImplCopyWith<_$ReviewMeetingModelImpl> get copyWith =>
      __$$ReviewMeetingModelImplCopyWithImpl<_$ReviewMeetingModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReviewMeetingModelImplToJson(this);
  }
}

abstract class _ReviewMeetingModel implements ReviewMeetingModel {
  const factory _ReviewMeetingModel({
    @JsonKey(name: 'id') final int? id,
    @JsonKey(name: 'meetingName') final String? meetingName,
    @JsonKey(name: 'assignAttendees')
    final List<AttenUsersModel?>? assignAttendees,
    @JsonKey(name: 'meetingAgenda') final dynamic meetingAgenda,
    @JsonKey(name: 'meetingFlag') final String? meetingFlag,
    @JsonKey(name: 'initiativeId') final int? initiativeId,
    @JsonKey(name: 'initiativeName') final String? initiativeName,
    @JsonKey(name: 'projectId') final int? projectId,
    @JsonKey(name: 'projectName') final String? projectName,
    @JsonKey(name: 'meetingDate') final String? meetingDate,
  }) = _$ReviewMeetingModelImpl;

  factory _ReviewMeetingModel.fromJson(Map<String, dynamic> json) =
      _$ReviewMeetingModelImpl.fromJson;

  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'meetingName')
  String? get meetingName;
  @override
  @JsonKey(name: 'assignAttendees')
  List<AttenUsersModel?>? get assignAttendees;
  @override
  @JsonKey(name: 'meetingAgenda')
  dynamic get meetingAgenda;
  @override
  @JsonKey(name: 'meetingFlag')
  String? get meetingFlag;
  @override
  @JsonKey(name: 'initiativeId')
  int? get initiativeId;
  @override
  @JsonKey(name: 'initiativeName')
  String? get initiativeName;
  @override
  @JsonKey(name: 'projectId')
  int? get projectId;
  @override
  @JsonKey(name: 'projectName')
  String? get projectName;
  @override
  @JsonKey(name: 'meetingDate')
  String? get meetingDate;

  /// Create a copy of ReviewMeetingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReviewMeetingModelImplCopyWith<_$ReviewMeetingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
