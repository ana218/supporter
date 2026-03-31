import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

import '../attach/attach_model.dart';
import '../comments/comments_model.dart';

part 'qc_ticket_model.g.dart';
part 'qc_ticket_model.freezed.dart';

@freezed
class QcTicketModel with _$QcTicketModel {
  @JsonSerializable(explicitToJson: true)
  const factory QcTicketModel({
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
  }) = _QcTicketModel;
  factory QcTicketModel.fromJson(Map<String, dynamic> json) =>
      _$QcTicketModelFromJson(json);

  factory QcTicketModel.toJson(Map<String, dynamic> json) =>
      _$QcTicketModelFromJson(json);
}
