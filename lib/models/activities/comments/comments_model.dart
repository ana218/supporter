import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';

part 'comments_model.g.dart';
part 'comments_model.freezed.dart';

@freezed
class CommentsModel with _$CommentsModel {
  @JsonSerializable(explicitToJson: true)
  const factory CommentsModel({
    @JsonKey(name: 'commentId') int? commentId,
    @JsonKey(name: 'comment') String? comment,
    @JsonKey(name: 'createdOn') DateTime? createdOn,
  }) = _CommentsModel;
  factory CommentsModel.fromJson(Map<String, dynamic> json) =>
      _$CommentsModelFromJson(json);

  factory CommentsModel.toJson(Map<String, dynamic> json) =>
      _$CommentsModelFromJson(json);
}
