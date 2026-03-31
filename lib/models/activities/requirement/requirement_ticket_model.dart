import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import '../attach/attach_model.dart';

part 'requirement_ticket_model.g.dart';
part 'requirement_ticket_model.freezed.dart';

@freezed
class RequirementTicketModel with _$RequirementTicketModel {
  @JsonSerializable(explicitToJson: true)
  const factory RequirementTicketModel({
    @JsonKey(name: 'requirementId') int? requirementId,
    @JsonKey(name: 'requirementName') String? requirementName,
    @JsonKey(name: 'componentId') int? componentId,
    @JsonKey(name: 'componentName') String? componentName,
    @JsonKey(name: 'skillId') int? skillId,
    @JsonKey(name: 'skillName') String? skillName,
    @JsonKey(name: 'relatedRequirements') String? relatedRequirements,
    @JsonKey(name: 'requirementDetails') String? requirementDetails,
    @JsonKey(name: 'attachmentDTOS') List<AttachActivityModel?>? attachmentDTOS,
  }) = _RequirementTicketModel;
  factory RequirementTicketModel.fromJson(Map<String, dynamic> json) =>
      _$RequirementTicketModelFromJson(json);

  factory RequirementTicketModel.toJson(Map<String, dynamic> json) =>
      _$RequirementTicketModelFromJson(json);
}
