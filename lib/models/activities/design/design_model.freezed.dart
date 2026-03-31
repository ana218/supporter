// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'design_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ActivityDesignModel _$ActivityDesignModelFromJson(Map<String, dynamic> json) {
  return _ActivityDesignModel.fromJson(json);
}

/// @nodoc
mixin _$ActivityDesignModel {
  @JsonKey(name: 'designId')
  int? get designId => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentId')
  int? get componentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'componentName')
  String? get componentName => throw _privateConstructorUsedError;
  @JsonKey(name: 'designName')
  String? get designName => throw _privateConstructorUsedError;
  @JsonKey(name: 'designTypeId')
  int? get designTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillId')
  int? get skillId => throw _privateConstructorUsedError;
  @JsonKey(name: 'skillName')
  String? get skillName => throw _privateConstructorUsedError;
  @JsonKey(name: 'designTypeName')
  String? get designTypeName => throw _privateConstructorUsedError;
  @JsonKey(name: 'designDetails')
  String? get designDetails => throw _privateConstructorUsedError;
  @JsonKey(name: 'requirementDTOS')
  List<ReqFileModel?>? get reqDTOS => throw _privateConstructorUsedError;
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS =>
      throw _privateConstructorUsedError;

  /// Serializes this ActivityDesignModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ActivityDesignModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ActivityDesignModelCopyWith<ActivityDesignModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ActivityDesignModelCopyWith<$Res> {
  factory $ActivityDesignModelCopyWith(
    ActivityDesignModel value,
    $Res Function(ActivityDesignModel) then,
  ) = _$ActivityDesignModelCopyWithImpl<$Res, ActivityDesignModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'designId') int? designId,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'designName') String? designName,
    @JsonKey(name: 'designTypeId') int? designTypeId,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'designTypeName') String? designTypeName,
    @JsonKey(name: 'designDetails') String? designDetails,
    @JsonKey(name: 'requirementDTOS') List<ReqFileModel?>? reqDTOS,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
  });
}

/// @nodoc
class _$ActivityDesignModelCopyWithImpl<$Res, $Val extends ActivityDesignModel>
    implements $ActivityDesignModelCopyWith<$Res> {
  _$ActivityDesignModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ActivityDesignModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designId = freezed,
    Object? componentId = freezed,
    Object? componentName = freezed,
    Object? designName = freezed,
    Object? designTypeId = freezed,
    Object? skillId = freezed,
    Object? skillName = freezed,
    Object? designTypeName = freezed,
    Object? designDetails = freezed,
    Object? reqDTOS = freezed,
    Object? attachmentDTOS = freezed,
  }) {
    return _then(
      _value.copyWith(
            designId: freezed == designId
                ? _value.designId
                : designId // ignore: cast_nullable_to_non_nullable
                      as int?,
            componentId: freezed == componentId
                ? _value.componentId
                : componentId // ignore: cast_nullable_to_non_nullable
                      as int?,
            componentName: freezed == componentName
                ? _value.componentName
                : componentName // ignore: cast_nullable_to_non_nullable
                      as String?,
            designName: freezed == designName
                ? _value.designName
                : designName // ignore: cast_nullable_to_non_nullable
                      as String?,
            designTypeId: freezed == designTypeId
                ? _value.designTypeId
                : designTypeId // ignore: cast_nullable_to_non_nullable
                      as int?,
            skillId: freezed == skillId
                ? _value.skillId
                : skillId // ignore: cast_nullable_to_non_nullable
                      as int?,
            skillName: freezed == skillName
                ? _value.skillName
                : skillName // ignore: cast_nullable_to_non_nullable
                      as String?,
            designTypeName: freezed == designTypeName
                ? _value.designTypeName
                : designTypeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            designDetails: freezed == designDetails
                ? _value.designDetails
                : designDetails // ignore: cast_nullable_to_non_nullable
                      as String?,
            reqDTOS: freezed == reqDTOS
                ? _value.reqDTOS
                : reqDTOS // ignore: cast_nullable_to_non_nullable
                      as List<ReqFileModel?>?,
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
abstract class _$$ActivityDesignModelImplCopyWith<$Res>
    implements $ActivityDesignModelCopyWith<$Res> {
  factory _$$ActivityDesignModelImplCopyWith(
    _$ActivityDesignModelImpl value,
    $Res Function(_$ActivityDesignModelImpl) then,
  ) = __$$ActivityDesignModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'designId') int? designId,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'designName') String? designName,
    @JsonKey(name: 'designTypeId') int? designTypeId,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'designTypeName') String? designTypeName,
    @JsonKey(name: 'designDetails') String? designDetails,
    @JsonKey(name: 'requirementDTOS') List<ReqFileModel?>? reqDTOS,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
  });
}

/// @nodoc
class __$$ActivityDesignModelImplCopyWithImpl<$Res>
    extends _$ActivityDesignModelCopyWithImpl<$Res, _$ActivityDesignModelImpl>
    implements _$$ActivityDesignModelImplCopyWith<$Res> {
  __$$ActivityDesignModelImplCopyWithImpl(
    _$ActivityDesignModelImpl _value,
    $Res Function(_$ActivityDesignModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ActivityDesignModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? designId = freezed,
    Object? componentId = freezed,
    Object? componentName = freezed,
    Object? designName = freezed,
    Object? designTypeId = freezed,
    Object? skillId = freezed,
    Object? skillName = freezed,
    Object? designTypeName = freezed,
    Object? designDetails = freezed,
    Object? reqDTOS = freezed,
    Object? attachmentDTOS = freezed,
  }) {
    return _then(
      _$ActivityDesignModelImpl(
        designId: freezed == designId
            ? _value.designId
            : designId // ignore: cast_nullable_to_non_nullable
                  as int?,
        componentId: freezed == componentId
            ? _value.componentId
            : componentId // ignore: cast_nullable_to_non_nullable
                  as int?,
        componentName: freezed == componentName
            ? _value.componentName
            : componentName // ignore: cast_nullable_to_non_nullable
                  as String?,
        designName: freezed == designName
            ? _value.designName
            : designName // ignore: cast_nullable_to_non_nullable
                  as String?,
        designTypeId: freezed == designTypeId
            ? _value.designTypeId
            : designTypeId // ignore: cast_nullable_to_non_nullable
                  as int?,
        skillId: freezed == skillId
            ? _value.skillId
            : skillId // ignore: cast_nullable_to_non_nullable
                  as int?,
        skillName: freezed == skillName
            ? _value.skillName
            : skillName // ignore: cast_nullable_to_non_nullable
                  as String?,
        designTypeName: freezed == designTypeName
            ? _value.designTypeName
            : designTypeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        designDetails: freezed == designDetails
            ? _value.designDetails
            : designDetails // ignore: cast_nullable_to_non_nullable
                  as String?,
        reqDTOS: freezed == reqDTOS
            ? _value._reqDTOS
            : reqDTOS // ignore: cast_nullable_to_non_nullable
                  as List<ReqFileModel?>?,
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
class _$ActivityDesignModelImpl
    with DiagnosticableTreeMixin
    implements _ActivityDesignModel {
  const _$ActivityDesignModelImpl({
    @JsonKey(name: 'designId') this.designId,
    @JsonKey(name: 'componentId') this.componentId,
    @JsonKey(name: 'componentName') this.componentName,
    @JsonKey(name: 'designName') this.designName,
    @JsonKey(name: 'designTypeId') this.designTypeId,
    @JsonKey(name: 'skillId') this.skillId,
    @JsonKey(name: 'skillName') this.skillName,
    @JsonKey(name: 'designTypeName') this.designTypeName,
    @JsonKey(name: 'designDetails') this.designDetails,
    @JsonKey(name: 'requirementDTOS') final List<ReqFileModel?>? reqDTOS,
    @JsonKey(name: 'attachmentDTOS')
    final List<AttachActivityModel?>? attachmentDTOS,
  }) : _reqDTOS = reqDTOS,
       _attachmentDTOS = attachmentDTOS;

  factory _$ActivityDesignModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ActivityDesignModelImplFromJson(json);

  @override
  @JsonKey(name: 'designId')
  final int? designId;
  @override
  @JsonKey(name: 'componentId')
  final int? componentId;
  @override
  @JsonKey(name: 'componentName')
  final String? componentName;
  @override
  @JsonKey(name: 'designName')
  final String? designName;
  @override
  @JsonKey(name: 'designTypeId')
  final int? designTypeId;
  @override
  @JsonKey(name: 'skillId')
  final int? skillId;
  @override
  @JsonKey(name: 'skillName')
  final String? skillName;
  @override
  @JsonKey(name: 'designTypeName')
  final String? designTypeName;
  @override
  @JsonKey(name: 'designDetails')
  final String? designDetails;
  final List<ReqFileModel?>? _reqDTOS;
  @override
  @JsonKey(name: 'requirementDTOS')
  List<ReqFileModel?>? get reqDTOS {
    final value = _reqDTOS;
    if (value == null) return null;
    if (_reqDTOS is EqualUnmodifiableListView) return _reqDTOS;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
    return 'ActivityDesignModel(designId: $designId, componentId: $componentId, componentName: $componentName, designName: $designName, designTypeId: $designTypeId, skillId: $skillId, skillName: $skillName, designTypeName: $designTypeName, designDetails: $designDetails, reqDTOS: $reqDTOS, attachmentDTOS: $attachmentDTOS)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'ActivityDesignModel'))
      ..add(DiagnosticsProperty('designId', designId))
      ..add(DiagnosticsProperty('componentId', componentId))
      ..add(DiagnosticsProperty('componentName', componentName))
      ..add(DiagnosticsProperty('designName', designName))
      ..add(DiagnosticsProperty('designTypeId', designTypeId))
      ..add(DiagnosticsProperty('skillId', skillId))
      ..add(DiagnosticsProperty('skillName', skillName))
      ..add(DiagnosticsProperty('designTypeName', designTypeName))
      ..add(DiagnosticsProperty('designDetails', designDetails))
      ..add(DiagnosticsProperty('reqDTOS', reqDTOS))
      ..add(DiagnosticsProperty('attachmentDTOS', attachmentDTOS));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ActivityDesignModelImpl &&
            (identical(other.designId, designId) ||
                other.designId == designId) &&
            (identical(other.componentId, componentId) ||
                other.componentId == componentId) &&
            (identical(other.componentName, componentName) ||
                other.componentName == componentName) &&
            (identical(other.designName, designName) ||
                other.designName == designName) &&
            (identical(other.designTypeId, designTypeId) ||
                other.designTypeId == designTypeId) &&
            (identical(other.skillId, skillId) || other.skillId == skillId) &&
            (identical(other.skillName, skillName) ||
                other.skillName == skillName) &&
            (identical(other.designTypeName, designTypeName) ||
                other.designTypeName == designTypeName) &&
            (identical(other.designDetails, designDetails) ||
                other.designDetails == designDetails) &&
            const DeepCollectionEquality().equals(other._reqDTOS, _reqDTOS) &&
            const DeepCollectionEquality().equals(
              other._attachmentDTOS,
              _attachmentDTOS,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    designId,
    componentId,
    componentName,
    designName,
    designTypeId,
    skillId,
    skillName,
    designTypeName,
    designDetails,
    const DeepCollectionEquality().hash(_reqDTOS),
    const DeepCollectionEquality().hash(_attachmentDTOS),
  );

  /// Create a copy of ActivityDesignModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ActivityDesignModelImplCopyWith<_$ActivityDesignModelImpl> get copyWith =>
      __$$ActivityDesignModelImplCopyWithImpl<_$ActivityDesignModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ActivityDesignModelImplToJson(this);
  }
}

abstract class _ActivityDesignModel implements ActivityDesignModel {
  const factory _ActivityDesignModel({
    @JsonKey(name: 'designId') final int? designId,
    @JsonKey(name: 'componentId') final int? componentId,
    @JsonKey(name: 'componentName') final String? componentName,
    @JsonKey(name: 'designName') final String? designName,
    @JsonKey(name: 'designTypeId') final int? designTypeId,
    @JsonKey(name: 'skillId') final int? skillId,
    @JsonKey(name: 'skillName') final String? skillName,
    @JsonKey(name: 'designTypeName') final String? designTypeName,
    @JsonKey(name: 'designDetails') final String? designDetails,
    @JsonKey(name: 'requirementDTOS') final List<ReqFileModel?>? reqDTOS,
    @JsonKey(name: 'attachmentDTOS')
    final List<AttachActivityModel?>? attachmentDTOS,
  }) = _$ActivityDesignModelImpl;

  factory _ActivityDesignModel.fromJson(Map<String, dynamic> json) =
      _$ActivityDesignModelImpl.fromJson;

  @override
  @JsonKey(name: 'designId')
  int? get designId;
  @override
  @JsonKey(name: 'componentId')
  int? get componentId;
  @override
  @JsonKey(name: 'componentName')
  String? get componentName;
  @override
  @JsonKey(name: 'designName')
  String? get designName;
  @override
  @JsonKey(name: 'designTypeId')
  int? get designTypeId;
  @override
  @JsonKey(name: 'skillId')
  int? get skillId;
  @override
  @JsonKey(name: 'skillName')
  String? get skillName;
  @override
  @JsonKey(name: 'designTypeName')
  String? get designTypeName;
  @override
  @JsonKey(name: 'designDetails')
  String? get designDetails;
  @override
  @JsonKey(name: 'requirementDTOS')
  List<ReqFileModel?>? get reqDTOS;
  @override
  @JsonKey(name: 'attachmentDTOS')
  List<AttachActivityModel?>? get attachmentDTOS;

  /// Create a copy of ActivityDesignModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ActivityDesignModelImplCopyWith<_$ActivityDesignModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
