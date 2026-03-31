// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attach_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AttachActivityModel _$AttachActivityModelFromJson(Map<String, dynamic> json) {
  return _AttachActivityModel.fromJson(json);
}

/// @nodoc
mixin _$AttachActivityModel {
  @JsonKey(name: 'attachmentID')
  int? get attachmentID => throw _privateConstructorUsedError;
  @JsonKey(name: 'fileName')
  String? get fileName => throw _privateConstructorUsedError;

  /// Serializes this AttachActivityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttachActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttachActivityModelCopyWith<AttachActivityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttachActivityModelCopyWith<$Res> {
  factory $AttachActivityModelCopyWith(
    AttachActivityModel value,
    $Res Function(AttachActivityModel) then,
  ) = _$AttachActivityModelCopyWithImpl<$Res, AttachActivityModel>;
  @useResult
  $Res call({
    @JsonKey(name: 'attachmentID') int? attachmentID,
    @JsonKey(name: 'fileName') String? fileName,
  });
}

/// @nodoc
class _$AttachActivityModelCopyWithImpl<$Res, $Val extends AttachActivityModel>
    implements $AttachActivityModelCopyWith<$Res> {
  _$AttachActivityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttachActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? attachmentID = freezed, Object? fileName = freezed}) {
    return _then(
      _value.copyWith(
            attachmentID: freezed == attachmentID
                ? _value.attachmentID
                : attachmentID // ignore: cast_nullable_to_non_nullable
                      as int?,
            fileName: freezed == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AttachActivityModelImplCopyWith<$Res>
    implements $AttachActivityModelCopyWith<$Res> {
  factory _$$AttachActivityModelImplCopyWith(
    _$AttachActivityModelImpl value,
    $Res Function(_$AttachActivityModelImpl) then,
  ) = __$$AttachActivityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'attachmentID') int? attachmentID,
    @JsonKey(name: 'fileName') String? fileName,
  });
}

/// @nodoc
class __$$AttachActivityModelImplCopyWithImpl<$Res>
    extends _$AttachActivityModelCopyWithImpl<$Res, _$AttachActivityModelImpl>
    implements _$$AttachActivityModelImplCopyWith<$Res> {
  __$$AttachActivityModelImplCopyWithImpl(
    _$AttachActivityModelImpl _value,
    $Res Function(_$AttachActivityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AttachActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? attachmentID = freezed, Object? fileName = freezed}) {
    return _then(
      _$AttachActivityModelImpl(
        attachmentID: freezed == attachmentID
            ? _value.attachmentID
            : attachmentID // ignore: cast_nullable_to_non_nullable
                  as int?,
        fileName: freezed == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$AttachActivityModelImpl
    with DiagnosticableTreeMixin
    implements _AttachActivityModel {
  const _$AttachActivityModelImpl({
    @JsonKey(name: 'attachmentID') this.attachmentID,
    @JsonKey(name: 'fileName') this.fileName,
  });

  factory _$AttachActivityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttachActivityModelImplFromJson(json);

  @override
  @JsonKey(name: 'attachmentID')
  final int? attachmentID;
  @override
  @JsonKey(name: 'fileName')
  final String? fileName;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'AttachActivityModel(attachmentID: $attachmentID, fileName: $fileName)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'AttachActivityModel'))
      ..add(DiagnosticsProperty('attachmentID', attachmentID))
      ..add(DiagnosticsProperty('fileName', fileName));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttachActivityModelImpl &&
            (identical(other.attachmentID, attachmentID) ||
                other.attachmentID == attachmentID) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, attachmentID, fileName);

  /// Create a copy of AttachActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttachActivityModelImplCopyWith<_$AttachActivityModelImpl> get copyWith =>
      __$$AttachActivityModelImplCopyWithImpl<_$AttachActivityModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AttachActivityModelImplToJson(this);
  }
}

abstract class _AttachActivityModel implements AttachActivityModel {
  const factory _AttachActivityModel({
    @JsonKey(name: 'attachmentID') final int? attachmentID,
    @JsonKey(name: 'fileName') final String? fileName,
  }) = _$AttachActivityModelImpl;

  factory _AttachActivityModel.fromJson(Map<String, dynamic> json) =
      _$AttachActivityModelImpl.fromJson;

  @override
  @JsonKey(name: 'attachmentID')
  int? get attachmentID;
  @override
  @JsonKey(name: 'fileName')
  String? get fileName;

  /// Create a copy of AttachActivityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttachActivityModelImplCopyWith<_$AttachActivityModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
