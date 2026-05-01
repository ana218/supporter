import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/vibes/vibes_model.dart';
import '../../public/shared/enum.dart';
import 'vibes_state.dart';

class VibesCubit extends Cubit<VibesState> {
  VibesCubit() : super(const VibesState());

  void loadGroups() {
    emit(state.copyWith(status: RequestStatus.loading));
    Future.delayed(const Duration(milliseconds: 700), () {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: RequestStatus.success,
          groups: VibesDummyData.groups,
        ),
      );
    });
  }

  void updateSearch(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void clearSearch() {
    emit(state.copyWith(searchQuery: ''));
  }

  // ── Activity completion ──────────────────────────────────────────────────

  void toggleMemberActivity({
    required String groupId,
    required String activityId,
    required String memberId,
  }) {
    final updatedGroups = state.groups.map((g) {
      if (g.id != groupId) return g;
      final updatedActivities = g.activities.map((a) {
        if (a.id != activityId) return a;
        final completions = Map<String, bool>.from(a.memberCompletions);
        completions[memberId] = !(completions[memberId] ?? false);
        return a.copyWith(memberCompletions: completions);
      }).toList();
      return g.copyWith(activities: updatedActivities);
    }).toList();
    emit(state.copyWith(groups: updatedGroups));
  }

  // ── Add Group form ───────────────────────────────────────────────────────

  void updateNewGroupName(String name) =>
      emit(state.copyWith(newGroupName: name));

  void updateNewGroupDesc(String desc) =>
      emit(state.copyWith(newGroupDesc: desc));

  void updateNewGroupColor(Color color) =>
      emit(state.copyWith(newGroupColor: color));

  void updateNewGroupEmoji(String emoji) =>
      emit(state.copyWith(newGroupEmoji: emoji));

  void toggleMemberSelection(String memberId) {
    final selected = List<String>.from(state.selectedMemberIds);
    if (selected.contains(memberId)) {
      selected.remove(memberId);
    } else {
      selected.add(memberId);
    }
    emit(state.copyWith(selectedMemberIds: selected));
  }

  void addActivityToNewGroup(ActivityModel activity) {
    final list = List<ActivityModel>.from(state.newActivities)..add(activity);
    emit(state.copyWith(newActivities: list));
  }

  void removeActivityFromNewGroup(String activityId) {
    final list =
        state.newActivities.where((a) => a.id != activityId).toList();
    emit(state.copyWith(newActivities: list));
  }

  void createGroup(BuildContext context) {
    if (state.newGroupName.trim().isEmpty) return;

    final members = VibesDummyData.allMembers
        .where((m) => state.selectedMemberIds.contains(m.id))
        .toList();

    final newGroup = GroupModel(
      id: 'g${DateTime.now().millisecondsSinceEpoch}',
      name: state.newGroupName.trim(),
      description: state.newGroupDesc.trim(),
      groupColor: state.newGroupColor,
      groupEmoji: state.newGroupEmoji,
      members: members,
      activities: state.newActivities,
    );

    emit(
      state.copyWith(
        groups: [newGroup, ...state.groups],
        status: RequestStatus.success,
        newGroupName: '',
        newGroupDesc: '',
        selectedMemberIds: [],
        newActivities: [],
        clearGroupImage: true,
      ),
    );
    Navigator.of(context).pop();
  }

  void resetNewGroupForm() {
    emit(
      state.copyWith(
        newGroupName: '',
        newGroupDesc: '',
        selectedMemberIds: [],
        newActivities: [],
        clearGroupImage: true,
        newGroupEmoji: '🎯',
        newGroupColor: const Color(0xFF137FEC),
      ),
    );
  }

  // ── Add Activity form ────────────────────────────────────────────────────

  void updateNewActivityName(String name) =>
      emit(state.copyWith(newActivityName: name));

  void updateNewActivityIcon(IconData icon) =>
      emit(state.copyWith(newActivityIcon: icon));

  void updateNewActivityFrequency(ActivityFrequency freq) =>
      emit(state.copyWith(newActivityFrequency: freq));

  void updateNewActivityDifficulty(ActivityDifficulty diff) =>
      emit(state.copyWith(newActivityDifficulty: diff));

  void updateNewActivityPoints(int points) =>
      emit(state.copyWith(newActivityPoints: points));

  ActivityModel buildAndResetActivity() {
    final activity = ActivityModel(
      id: 'a${DateTime.now().millisecondsSinceEpoch}',
      title: state.newActivityName.trim().isEmpty
          ? 'New Activity'
          : state.newActivityName.trim(),
      icon: state.newActivityIcon,
      frequency: state.newActivityFrequency,
      difficulty: state.newActivityDifficulty,
      points: state.newActivityPoints,
    );
    emit(
      state.copyWith(
        newActivityName: '',
        newActivityIcon: Icons.star,
        newActivityFrequency: ActivityFrequency.daily,
        newActivityDifficulty: ActivityDifficulty.medium,
        newActivityPoints: 20,
      ),
    );
    return activity;
  }

  void resetNewActivityForm() {
    emit(
      state.copyWith(
        newActivityName: '',
        newActivityIcon: Icons.star,
        newActivityFrequency: ActivityFrequency.daily,
        newActivityDifficulty: ActivityDifficulty.medium,
        newActivityPoints: 20,
      ),
    );
  }
}
