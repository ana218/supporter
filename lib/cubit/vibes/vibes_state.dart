import 'dart:io';

import 'package:flutter/material.dart';

import '../../models/vibes/vibes_model.dart';
import '../../public/shared/enum.dart';

class VibesState {
  final RequestStatus status;
  final List<GroupModel> groups;
  final String? error;
  final String searchQuery;

  // Add Group form fields
  final String newGroupName;
  final String newGroupDesc;
  final File? newGroupImage;
  final Color newGroupColor;
  final String newGroupEmoji;
  final List<String> selectedMemberIds;
  final List<ActivityModel> newActivities;

  // Add Activity form fields
  final String newActivityName;
  final IconData newActivityIcon;
  final ActivityFrequency newActivityFrequency;
  final ActivityDifficulty newActivityDifficulty;
  final int newActivityPoints;

  const VibesState({
    this.status = RequestStatus.initial,
    this.groups = const [],
    this.error,
    this.searchQuery = '',
    this.newGroupName = '',
    this.newGroupDesc = '',
    this.newGroupImage,
    this.newGroupColor = const Color(0xFF137FEC),
    this.newGroupEmoji = '🎯',
    this.selectedMemberIds = const [],
    this.newActivities = const [],
    this.newActivityName = '',
    this.newActivityIcon = Icons.star,
    this.newActivityFrequency = ActivityFrequency.daily,
    this.newActivityDifficulty = ActivityDifficulty.medium,
    this.newActivityPoints = 20,
  });

  VibesState copyWith({
    RequestStatus? status,
    List<GroupModel>? groups,
    String? error,
    String? searchQuery,
    String? newGroupName,
    String? newGroupDesc,
    File? newGroupImage,
    Color? newGroupColor,
    String? newGroupEmoji,
    List<String>? selectedMemberIds,
    List<ActivityModel>? newActivities,
    String? newActivityName,
    IconData? newActivityIcon,
    ActivityFrequency? newActivityFrequency,
    ActivityDifficulty? newActivityDifficulty,
    int? newActivityPoints,
    bool clearError = false,
    bool clearGroupImage = false,
  }) {
    return VibesState(
      status: status ?? this.status,
      groups: groups ?? this.groups,
      error: clearError ? null : (error ?? this.error),
      searchQuery: searchQuery ?? this.searchQuery,
      newGroupName: newGroupName ?? this.newGroupName,
      newGroupDesc: newGroupDesc ?? this.newGroupDesc,
      newGroupImage:
          clearGroupImage ? null : (newGroupImage ?? this.newGroupImage),
      newGroupColor: newGroupColor ?? this.newGroupColor,
      newGroupEmoji: newGroupEmoji ?? this.newGroupEmoji,
      selectedMemberIds: selectedMemberIds ?? this.selectedMemberIds,
      newActivities: newActivities ?? this.newActivities,
      newActivityName: newActivityName ?? this.newActivityName,
      newActivityIcon: newActivityIcon ?? this.newActivityIcon,
      newActivityFrequency: newActivityFrequency ?? this.newActivityFrequency,
      newActivityDifficulty:
          newActivityDifficulty ?? this.newActivityDifficulty,
      newActivityPoints: newActivityPoints ?? this.newActivityPoints,
    );
  }

  bool get isLoading => status == RequestStatus.loading;

  List<GroupModel> get filteredGroups {
    if (searchQuery.trim().isEmpty) return groups;
    final q = searchQuery.toLowerCase();
    return groups
        .where(
          (g) =>
              g.name.toLowerCase().contains(q) ||
              g.description.toLowerCase().contains(q),
        )
        .toList();
  }
}
