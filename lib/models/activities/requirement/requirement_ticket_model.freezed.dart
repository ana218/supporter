// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'requirement_ticket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

RequirementTicketModel _$RequirementTicketModelFromJson(
  Map<String, dynamic> json,
) {
  return _RequirementTicketModel.fromJson(json);
}

/// @nodoc
mixin _$RequirementTicketModel {
  @JsonKey(name: 'requirementId')
  int? get requirementId => throw _privateConstructorUsedError;
  @JsonKey(name: 'requirementName')
  String? get requirementName => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentId')
  int? get componentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentName')
  String? get componentName => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillId')
  int? get skillId => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillName')
  String? get skillName => throw _privateConstructorUsedError;
  @JsonKey(name: 'relatedRequirements')
  String? get relatedRequirements => throw _privateConstructorUsedError;
  @JsonKey(name: 'requirementDetails')
  String? get requirementDetails => throw _privateConstructorUsedError;
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS =>
      throw _privateConstructorUsedError;

  /// Serializes this RequirementTicketModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RequirementTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RequirementTicketModelCopyWith<RequirementTicketModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RequirementTicketModelCopyWith<$Res> {
  factory $RequirementTicketModelCopyWith(
    RequirementTicketModel value,
    $Res Function(RequirementTicketModel) then,
  ) = _$RequirementTicketModelCopyWithImpl<$Res, RequirementTicketModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'requirementName') String? requirementName,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'relatedRequirements') String? relatedRequirements,
    @JsonKey(name: 'requirementDetails') String? requirementDetails,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
  });
}

/// @nodoc
class _$RequirementTicketModelCopyWithImpl<
  $Res,
  $Val extends RequirementTicketModel
>
    implements $RequirementTicketModelCopyWith<$Res> {
  _$RequirementTicketModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RequirementTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requirementId = freezed,
    Object? requirementName = freezed,
    Object? componentId = freezed,
    Object? componentName = freezed,
    Object? skillId = freezed,
    Object? skillName = freezed,
    Object? relatedRequirements = freezed,
    Object? requirementDetails = freezed,
    Object? attachmentDTOS = freezed,
  }) {
    return _then(
      _value.copyWith(
            requirementId: freezed == requirementId
                ? _value.requirementId
                : requirementId // ignore: cast_nullable_to_non_nullable
                      as int?,
            requirementName: freezed == requirementName
                ? _value.requirementName
                : requirementName // ignore: cast_nullable_to_non_nullable
                      as String?,
            componentId: freezed == componentId
                ? _value.componentId
                : componentId // ignore: cast_nullable_to_non_nullable
                      as int?,
            componentName: freezed == componentName
                ? _value.componentName
                : componentName // ignore: cast_nullable_to_non_nullable
                      as String?,
            skillId: freezed == skillId
                ? _value.skillId
                : skillId // ignore: cast_nullable_to_non_nullable
                      as int?,
            skillName: freezed == skillName
                ? _value.skillName
                : skillName // ignore: cast_nullable_to_non_nullable
                      as String?,
            relatedRequirements: freezed == relatedRequirements
                ? _value.relatedRequirements
                : relatedRequirements // ignore: cast_nullable_to_non_nullable
                      as String?,
            requirementDetails: freezed == requirementDetails
                ? _value.requirementDetails
                : requirementDetails // ignore: cast_nullable_to_non_nullable
                      as String?,
            attachmentDTOS: freezed == attachmentDTOS
                ? _value.attachmentDTOS
                : attachmentDTOS // ignore: cast_nullable_to_non_nullable
                      as List<AttachActivityModel?>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RequirementTicketModelImplCopyWith<$Res>
    implements $RequirementTicketModelCopyWith<$Res> {
  factory _$$RequirementTicketModelImplCopyWith(
    _$RequirementTicketModelImpl value,
    $Res Function(_$RequirementTicketModelImpl) then,
  ) = __$$RequirementTicketModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'requirementName') String? requirementName,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'relatedRequirements') String? relatedRequirements,
    @JsonKey(name: 'requirementDetails') String? requirementDetails,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
  });
}

/// @nodoc
class __$$RequirementTicketModelImplCopyWithImpl<$Res>
    extends
        _$RequirementTicketModelCopyWithImpl<$Res, _$RequirementTicketModelImpl>
    implements _$$RequirementTicketModelImplCopyWith<$Res> {
  __$$RequirementTicketModelImplCopyWithImpl(
    _$RequirementTicketModelImpl _value,
    $Res Function(_$RequirementTicketModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RequirementTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requirementId = freezed,
    Object? requirementName = freezed,
    Object? componentId = freezed,
    Object? componentName = freezed,
    Object? skillId = freezed,
    Object? skillName = freezed,
    Object? relatedRequirements = freezed,
    Object? requirementDetails = freezed,
    Object? attachmentDTOS = freezed,
  }) {
    return _then(
      _$RequirementTicketModelImpl(
        requirementId: freezed == requirementId
            ? _value.requirementId
            : requirementId // ignore: cast_nullable_to_non_nullable
                  as int?,
        requirementName: freezed == requirementName
            ? _value.requirementName
            : requirementName // ignore: cast_nullable_to_non_nullable
                  as String?,
        componentId: freezed == componentId
            ? _value.componentId
            : componentId // ignore: cast_nullable_to_non_nullable
                  as int?,
        componentName: freezed == componentName
            ? _value.componentName
            : componentName // ignore: cast_nullable_to_non_nullable
                  as String?,
        skillId: freezed == skillId
            ? _value.skillId
            : skillId // ignore: cast_nullable_to_non_nullable
                  as int?,
        skillName: freezed == skillName
            ? _value.skillName
            : skillName // ignore: cast_nullable_to_non_nullable
                  as String?,
        relatedRequirements: freezed == relatedRequirements
            ? _value.relatedRequirements
            : relatedRequirements // ignore: cast_nullable_to_non_nullable
                  as String?,
        requirementDetails: freezed == requirementDetails
            ? _value.requirementDetails
            : requirementDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        attachmentDTOS: freezed == attachmentDTOS
            ? _value._attachmentDTOS
            : attachmentDTOS // ignore: cast_nullable_to_non_nullable
                  as List<AttachActivityModel?>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$RequirementTicketModelImpl
    with DiagnosticableTreeMixin
    implements _RequirementTicketModel {
  const _$RequirementTicketModelImpl({
    @JsonKey(name: 'requirementId') this.requirementId,
    @JsonKey(name: 'requirementName') this.requirementName,
    @JsonKey(name: 'componentId') this.componentId,
    @JsonKey(name: 'componentName') this.componentName,
    @JsonKey(name: 'skillId') this.skillId,
    @JsonKey(name: 'skillName') this.skillName,
    @JsonKey(name: 'relatedRequirements') this.relatedRequirements,
    @JsonKey(name: 'requirementDetails') this.requirementDetails,
    @JsonKey(name: 'attachmentDTOS')
    final List<AttachActivityModel?>? attachmentDTOS,
  }) : _attachmentDTOS = attachmentDTOS;

  factory _$RequirementTicketModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RequirementTicketModelImplFromJson(json);

  @override
  @JsonKey(name: 'requirementId')
  final int? requirementId;
  @override
  @JsonKey(name: 'requirementName')
  final String? requirementName;
  @override
  @JsonKey(name: 'componentId')
  final int? componentId;
  @override
  @JsonKey(name: 'componentName')
  final String? componentName;
  @override
  @JsonKey(name: 'skillId')
  final int? skillId;
  @override
  @JsonKey(name: 'skillName')
  final String? skillName;
  @override
  @JsonKey(name: 'relatedRequirements')
  final String? relatedRequirements;
  @override
  @JsonKey(name: 'requirementDetails')
  final String? requirementDetails;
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

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'RequirementTicketModel(requirementId: $requirementId, requirementName: $requirementName, componentId: $componentId, componentName: $componentName, skillId: $skillId, skillName: $skillName, relatedRequirements: $relatedRequirements, requirementDetails: $requirementDetails, attachmentDTOS: $attachmentDTOS)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'RequirementTicketModel'))
      ..add(DiagnosticsProperty('requirementId', requirementId))
      ..add(DiagnosticsProperty('requirementName', requirementName))
      ..add(DiagnosticsProperty('componentId', componentId))
      ..add(DiagnosticsProperty('componentName', componentName))
      ..add(DiagnosticsProperty('skillId', skillId))
      ..add(DiagnosticsProperty('skillName', skillName))
      ..add(DiagnosticsProperty('relatedRequirements', relatedRequirements))
      ..add(DiagnosticsProperty('requirementDetails', requirementDetails))
      ..add(DiagnosticsProperty('attachmentDTOS', attachmentDTOS));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RequirementTicketModelImpl &&
            (identical(other.requirementId, requirementId) ||
                other.requirementId == requirementId) &&
            (identical(other.requirementName, requirementName) ||
                other.requirementName == requirementName) &&
            (identical(other.componentId, componentId) ||
                other.componentId == componentId) &&
            (identical(other.componentName, componentName) ||
                other.componentName == componentName) &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.relatedRequirements, relatedRequirements) ||
                other.relatedRequirements == relatedRequirements) &&
            (identical(other.requirementDetails, requirementDetails) ||
                other.requirementDetails == requirementDetails) &&
            const DeepCollectionEquality().equals(
              other._attachmentDTOS,
              _attachmentDTOS,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    requirementId,
    requirementName,
    componentId,
    componentName,
    skillId,
    skillName,
    relatedRequirements,
    requirementDetails,
    const DeepCollectionEquality().hash(_attachmentDTOS),
  );

  /// Create a copy of RequirementTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RequirementTicketModelImplCopyWith<_$RequirementTicketModelImpl>
  get copyWith =>
      __$$RequirementTicketModelImplCopyWithImpl<_$RequirementTicketModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RequirementTicketModelImplToJson(this);
  }
}

abstract class _RequirementTicketModel implements RequirementTicketModel {
  const factory _RequirementTicketModel({
    @JsonKey(name: 'requirementId') final int? requirementId,
    @JsonKey(name: 'requirementName') final String? requirementName,
    @JsonKey(name: 'componentId') final int? componentId,
    @JsonKey(name: 'componentName') final String? componentName,
    @JsonKey(name: 'skillId') final int? skillId,
    @JsonKey(name: 'skillName') final String? skillName,
    @JsonKey(name: 'relatedRequirements') final String? relatedRequirements,
    @JsonKey(name: 'requirementDetails') final String? requirementDetails,
    @JsonKey(name: 'attachmentDTOS')
    final List<AttachActivityModel?>? attachmentDTOS,
  }) = _$RequirementTicketModelImpl;

  factory _RequirementTicketModel.fromJson(Map<String, dynamic> json) =
      _$RequirementTicketModelImpl.fromJson;

  @override
  @JsonKey(name: 'requirementId')
  int? get requirementId;
  @override
  @JsonKey(name: 'requirementName')
  String? get requirementName;
  @override
  @JsonKey(name: 'componentId')
  int? get componentId;
  @override
  @JsonKey(name: 'componentName')
  String? get componentName;
  @override
  @JsonKey(name: 'skillId')
  int? get skillId;
  @override
  @JsonKey(name: 'skillName')
  String? get skillName;
  @override
  @JsonKey(name: 'relatedRequirements')
  String? get relatedRequirements;
  @override
  @JsonKey(name: 'requirementDetails')
  String? get requirementDetails;
  @override
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS;

  /// Create a copy of RequirementTicketModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RequirementTicketModelImplCopyWith<_$RequirementTicketModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
