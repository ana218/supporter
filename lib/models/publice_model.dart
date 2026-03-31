import 'package:flutter/material.dart';

import '../public/shared/strings.dart';

class ChartData {
  final String label;
  final double? value;
  final Color color;

  ChartData(this.label, this.value, this.color);
}

List<CompletionModel?> get completionList => [
  CompletionModel(Strings.done, 'D'),
  CompletionModel(Strings.notDone, 'I'),
  CompletionModel(Strings.lateActivity, 'I'),
];

class CompletionModel {
  final String title;
  final String code;

  CompletionModel(this.title, this.code);
}

List<ActivityTypeModel?> get activityTypeList => [
  ActivityTypeModel(Strings.meeting, 'M', 3),
  ActivityTypeModel(Strings.task, 'T', 2),
  ActivityTypeModel(Strings.call, 'C', 1),
];

class ActivityTypeModel {
  final String title;
  final String code;
  final int type;

  ActivityTypeModel(this.title, this.code, this.type);
}

List<LocalStatusModel?> get localStatusList => [
  LocalStatusModel(Strings.inProgress, 'I'),
  LocalStatusModel(Strings.pending, 'P'),
  // LocalStatusModel(Strings.absent, 'A'),
  LocalStatusModel(Strings.done, 'D'),
  LocalStatusModel(Strings.submit, 'S'),
  LocalStatusModel(Strings.cancel, 'C'),
  LocalStatusModel(Strings.returnStatus, 'R'),

  LocalStatusModel(Strings.canceled, '0'),
  LocalStatusModel(Strings.finished, '1'),
  LocalStatusModel(Strings.onGoing, '2'),
];

class LocalStatusModel {
  final String title;
  final String code;

  LocalStatusModel(this.title, this.code);
}
