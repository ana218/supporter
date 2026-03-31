import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import '../attach/attach_model.dart';
import '../req file/req_file_model.dart';

part 'design_model.g.dart';
part 'design_model.freezed.dart';

@freezed
class ActivityDesignModel with _$ActivityDesignModel {
  @JsonSerializable(explicitToJson: true)
  const factory ActivityDesignModel({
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
  }) = _ActivityDesignModel;
  factory ActivityDesignModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityDesignModelFromJson(json);

  factory ActivityDesignModel.toJson(Map<String, dynamic> json) =>
      _$ActivityDesignModelFromJson(json);
}
