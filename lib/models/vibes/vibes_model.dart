import 'package:flutter/material.dart';

enum ActivityFrequency { daily, weekly }

enum ActivityDifficulty { easy, medium, hard }

class ActivityModel {
  final String id;
  final String title;
  final IconData icon;
  final ActivityFrequency frequency;
  final ActivityDifficulty difficulty;
  final int points;
  final Map<String, bool> memberCompletions;

  const ActivityModel({
    required this.id,
    required this.title,
    required this.icon,
    required this.frequency,
    required this.difficulty,
    required this.points,
    this.memberCompletions = const {},
  });

  ActivityModel copyWith({
    String? id,
    String? title,
    IconData? icon,
    ActivityFrequency? frequency,
    ActivityDifficulty? difficulty,
    int? points,
    Map<String, bool>? memberCompletions,
  }) {
    return ActivityModel(
      id: id ?? this.id,
      title: title ?? this.title,
      icon: icon ?? this.icon,
      frequency: frequency ?? this.frequency,
      difficulty: difficulty ?? this.difficulty,
      points: points ?? this.points,
      memberCompletions: memberCompletions ?? this.memberCompletions,
    );
  }

  double completionRate(List<String> memberIds) {
    if (memberIds.isEmpty) return 0;
    final completed =
        memberIds.where((id) => memberCompletions[id] == true).length;
    return completed / memberIds.length;
  }

  String get difficultyLabel {
    switch (difficulty) {
      case ActivityDifficulty.easy:
        return 'Easy';
      case ActivityDifficulty.medium:
        return 'Medium';
      case ActivityDifficulty.hard:
        return 'Hard';
    }
  }

  Color get difficultyColor {
    switch (difficulty) {
      case ActivityDifficulty.easy:
        return Colors.green;
      case ActivityDifficulty.medium:
        return Colors.orange;
      case ActivityDifficulty.hard:
        return Colors.red;
    }
  }

  String get frequencyLabel {
    switch (frequency) {
      case ActivityFrequency.daily:
        return 'Daily';
      case ActivityFrequency.weekly:
        return 'Weekly';
    }
  }
}

class MemberModel {
  final String id;
  final String name;
  final String avatarEmoji;
  final Color avatarColor;
  final int completedActivities;
  final int streakDays;
  final int totalPoints;

  const MemberModel({
    required this.id,
    required this.name,
    required this.avatarEmoji,
    required this.avatarColor,
    required this.completedActivities,
    required this.streakDays,
    required this.totalPoints,
  });

  MemberModel copyWith({
    String? id,
    String? name,
    String? avatarEmoji,
    Color? avatarColor,
    int? completedActivities,
    int? streakDays,
    int? totalPoints,
  }) {
    return MemberModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarEmoji: avatarEmoji ?? this.avatarEmoji,
      avatarColor: avatarColor ?? this.avatarColor,
      completedActivities: completedActivities ?? this.completedActivities,
      streakDays: streakDays ?? this.streakDays,
      totalPoints: totalPoints ?? this.totalPoints,
    );
  }

  String get rankBadge {
    if (totalPoints >= 500) return '🏆';
    if (totalPoints >= 300) return '🥈';
    if (totalPoints >= 150) return '🥉';
    return '⭐';
  }

  String get rankLabel {
    if (totalPoints >= 500) return 'Legend';
    if (totalPoints >= 300) return 'Silver';
    if (totalPoints >= 150) return 'Bronze';
    return 'Starter';
  }
}

class GroupModel {
  final String id;
  final String name;
  final String description;
  final Color groupColor;
  final String groupEmoji;
  final List<MemberModel> members;
  final List<ActivityModel> activities;

  const GroupModel({
    required this.id,
    required this.name,
    required this.description,
    required this.groupColor,
    required this.groupEmoji,
    required this.members,
    required this.activities,
  });

  GroupModel copyWith({
    String? id,
    String? name,
    String? description,
    Color? groupColor,
    String? groupEmoji,
    List<MemberModel>? members,
    List<ActivityModel>? activities,
  }) {
    return GroupModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      groupColor: groupColor ?? this.groupColor,
      groupEmoji: groupEmoji ?? this.groupEmoji,
      members: members ?? this.members,
      activities: activities ?? this.activities,
    );
  }

  double get completionRate {
    if (activities.isEmpty) return 0;
    final memberIds = members.map((m) => m.id).toList();
    final total = activities.fold(
      0.0,
      (sum, a) => sum + a.completionRate(memberIds),
    );
    return total / activities.length;
  }

  MemberModel? get topPerformer {
    if (members.isEmpty) return null;
    return members.reduce(
      (a, b) => a.totalPoints > b.totalPoints ? a : b,
    );
  }

  List<MemberModel> get rankedMembers {
    final sorted = [...members];
    sorted.sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
    return sorted;
  }
}

// ==============================================================
// Dummy Data
// ==============================================================

class VibesDummyData {
  static final List<MemberModel> allMembers = [
    const MemberModel(
      id: 'm1',
      name: 'Ahmed Tarek',
      avatarEmoji: 'AT',
      avatarColor: Color(0xFF137FEC),
      completedActivities: 45,
      streakDays: 12,
      totalPoints: 540,
    ),
    const MemberModel(
      id: 'm2',
      name: 'Sara Ahmed',
      avatarEmoji: 'SA',
      avatarColor: Color(0xFF6900A9),
      completedActivities: 38,
      streakDays: 9,
      totalPoints: 420,
    ),
    const MemberModel(
      id: 'm3',
      name: 'Mohamed Ali',
      avatarEmoji: 'MA',
      avatarColor: Color(0xFF0D9488),
      completedActivities: 30,
      streakDays: 7,
      totalPoints: 310,
    ),
    const MemberModel(
      id: 'm4',
      name: 'Nour Hassan',
      avatarEmoji: 'NH',
      avatarColor: Color(0xFFF59E0B),
      completedActivities: 22,
      streakDays: 5,
      totalPoints: 240,
    ),
    const MemberModel(
      id: 'm5',
      name: 'Omar Youssef',
      avatarEmoji: 'OY',
      avatarColor: Color(0xFFEF4444),
      completedActivities: 15,
      streakDays: 3,
      totalPoints: 160,
    ),
    const MemberModel(
      id: 'm6',
      name: 'Layla Mostafa',
      avatarEmoji: 'LM',
      avatarColor: Color(0xFFEC4899),
      completedActivities: 10,
      streakDays: 2,
      totalPoints: 90,
    ),
  ];

  static final List<GroupModel> groups = [
    GroupModel(
      id: 'g1',
      name: 'Morning Warriors',
      description:
          'A group dedicated to morning routines and early rising habits for a productive day.',
      groupColor: const Color(0xFF137FEC),
      groupEmoji: '☀️',
      members: allMembers.take(4).toList(),
      activities: [
        const ActivityModel(
          id: 'a1',
          title: 'Morning Run',
          icon: Icons.directions_run,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.medium,
          points: 30,
          memberCompletions: {'m1': true, 'm2': true, 'm3': false, 'm4': true},
        ),
        const ActivityModel(
          id: 'a2',
          title: 'Meditation',
          icon: Icons.self_improvement,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.easy,
          points: 15,
          memberCompletions: {'m1': true, 'm2': false, 'm3': true, 'm4': true},
        ),
        const ActivityModel(
          id: 'a3',
          title: 'Read 30 Minutes',
          icon: Icons.menu_book,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.easy,
          points: 20,
          memberCompletions: {'m1': true, 'm2': true, 'm3': true, 'm4': false},
        ),
        const ActivityModel(
          id: 'a4',
          title: 'Weekly Journal',
          icon: Icons.edit_note,
          frequency: ActivityFrequency.weekly,
          difficulty: ActivityDifficulty.medium,
          points: 50,
          memberCompletions: {'m1': true, 'm2': false, 'm3': false, 'm4': true},
        ),
      ],
    ),
    GroupModel(
      id: 'g2',
      name: 'Fitness Crew',
      description:
          'Push your limits! Gym sessions, healthy eating, and fitness goals.',
      groupColor: const Color(0xFFEF4444),
      groupEmoji: '💪',
      members: allMembers.skip(1).take(4).toList(),
      activities: [
        const ActivityModel(
          id: 'a5',
          title: 'Gym Session',
          icon: Icons.fitness_center,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.hard,
          points: 50,
          memberCompletions: {
            'm2': true,
            'm3': false,
            'm4': true,
            'm5': true,
          },
        ),
        const ActivityModel(
          id: 'a6',
          title: 'Drink 3L Water',
          icon: Icons.water_drop,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.easy,
          points: 10,
          memberCompletions: {
            'm2': true,
            'm3': true,
            'm4': false,
            'm5': true,
          },
        ),
        const ActivityModel(
          id: 'a7',
          title: 'Meal Prep',
          icon: Icons.restaurant_menu,
          frequency: ActivityFrequency.weekly,
          difficulty: ActivityDifficulty.medium,
          points: 40,
          memberCompletions: {
            'm2': false,
            'm3': true,
            'm4': true,
            'm5': false,
          },
        ),
      ],
    ),
    GroupModel(
      id: 'g3',
      name: 'Study Circle',
      description:
          'Academic excellence through daily study habits, coding practice, and knowledge sharing.',
      groupColor: const Color(0xFF6900A9),
      groupEmoji: '📚',
      members: allMembers,
      activities: [
        const ActivityModel(
          id: 'a8',
          title: 'Study 2 Hours',
          icon: Icons.school,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.medium,
          points: 30,
          memberCompletions: {
            'm1': true,
            'm2': false,
            'm3': true,
            'm4': true,
            'm5': false,
            'm6': true,
          },
        ),
        const ActivityModel(
          id: 'a9',
          title: 'Practice Coding',
          icon: Icons.code,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.hard,
          points: 40,
          memberCompletions: {
            'm1': true,
            'm2': true,
            'm3': false,
            'm4': false,
            'm5': true,
            'm6': false,
          },
        ),
        const ActivityModel(
          id: 'a10',
          title: 'Watch Tutorial',
          icon: Icons.play_circle_outline,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.easy,
          points: 15,
          memberCompletions: {
            'm1': false,
            'm2': true,
            'm3': true,
            'm4': true,
            'm5': true,
            'm6': true,
          },
        ),
        const ActivityModel(
          id: 'a11',
          title: 'Group Discussion',
          icon: Icons.groups,
          frequency: ActivityFrequency.weekly,
          difficulty: ActivityDifficulty.medium,
          points: 60,
          memberCompletions: {
            'm1': true,
            'm2': true,
            'm3': false,
            'm4': true,
            'm5': false,
            'm6': true,
          },
        ),
      ],
    ),
    GroupModel(
      id: 'g4',
      name: 'Mindfulness Gang',
      description:
          'Mental wellness, gratitude practices, and mindfulness exercises for a balanced life.',
      groupColor: const Color(0xFF0D9488),
      groupEmoji: '🧘',
      members: allMembers.take(3).toList(),
      activities: [
        const ActivityModel(
          id: 'a12',
          title: 'Gratitude Journal',
          icon: Icons.favorite,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.easy,
          points: 20,
          memberCompletions: {'m1': true, 'm2': true, 'm3': false},
        ),
        const ActivityModel(
          id: 'a13',
          title: 'Yoga Session',
          icon: Icons.sports_gymnastics,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.medium,
          points: 35,
          memberCompletions: {'m1': false, 'm2': true, 'm3': true},
        ),
        const ActivityModel(
          id: 'a14',
          title: 'Digital Detox Hour',
          icon: Icons.phonelink_off,
          frequency: ActivityFrequency.daily,
          difficulty: ActivityDifficulty.hard,
          points: 45,
          memberCompletions: {'m1': true, 'm2': false, 'm3': false},
        ),
      ],
    ),
  ];

  static const List<IconData> activityIcons = [
    Icons.directions_run,
    Icons.fitness_center,
    Icons.self_improvement,
    Icons.menu_book,
    Icons.code,
    Icons.school,
    Icons.water_drop,
    Icons.restaurant_menu,
    Icons.favorite,
    Icons.sports_gymnastics,
    Icons.edit_note,
    Icons.groups,
    Icons.music_note,
    Icons.brush,
    Icons.camera_alt,
    Icons.hiking,
    Icons.sports_basketball,
    Icons.directions_bike,
    Icons.bedtime,
    Icons.emoji_nature,
    Icons.volunteer_activism,
    Icons.psychology,
    Icons.language,
    Icons.phone_android,
  ];

  static const List<Color> groupColors = [
    Color(0xFF137FEC),
    Color(0xFFEF4444),
    Color(0xFF6900A9),
    Color(0xFF0D9488),
    Color(0xFFF59E0B),
    Color(0xFFEC4899),
    Color(0xFF10B981),
    Color(0xFF6366F1),
  ];

  static const List<String> groupEmojis = [
    '☀️', '💪', '📚', '🧘', '🎯', '🚀', '🏋️',
    '🎨', '🎵', '🌱', '⚡', '🔥', '🌟', '💡',
  ];
}
