import 'package:flutter/material.dart';

import '../../../models/vibes/vibes_model.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import 'member_card_widget.dart';
import 'podium_widget.dart';

class LeaderboardWidget extends StatelessWidget {
  const LeaderboardWidget({super.key, required this.group});
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    final ranked = group.rankedMembers;

    if (ranked.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(space20),
          child: Text('No members yet', style: AppText.greyM),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(space15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Podium section
          PodiumWidget(rankedMembers: ranked),
          const SizedBox(height: space20),

          // Stats summary row
          _StatsSummaryRow(group: group),
          const SizedBox(height: space20),

          // Full leaderboard
          Text('Full Rankings', style: AppText.bodyM),
          const SizedBox(height: space10),
          ...ranked.asMap().entries.map(
            (e) => MemberCardWidget(member: e.value, rank: e.key + 1),
          ),
        ],
      ),
    );
  }
}

class _StatsSummaryRow extends StatelessWidget {
  const _StatsSummaryRow({required this.group});
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    final totalPts = group.members.fold(0, (s, m) => s + m.totalPoints);
    final maxStreak = group.members.isEmpty
        ? 0
        : group.members.map((m) => m.streakDays).reduce((a, b) => a > b ? a : b);
    final totalDone = group.members.fold(0, (s, m) => s + m.completedActivities);

    return Row(
      children: [
        Expanded(
          child: _SummaryCard(
            icon: Icons.emoji_events_rounded,
            color: Colors.amber,
            label: 'Total Points',
            value: '$totalPts',
          ),
        ),
        const SizedBox(width: space10),
        Expanded(
          child: _SummaryCard(
            icon: Icons.local_fire_department,
            color: Colors.deepOrange,
            label: 'Best Streak',
            value: '${maxStreak}d',
          ),
        ),
        const SizedBox(width: space10),
        Expanded(
          child: _SummaryCard(
            icon: Icons.check_circle_outline,
            color: AppColors.app,
            label: 'Total Done',
            value: '$totalDone',
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(space10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppText.bodyM.copyWith(color: color),
          ),
          Text(label, style: AppText.greyS, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
