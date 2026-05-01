import 'package:flutter/material.dart';

import '../../../models/vibes/vibes_model.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';

class ActivityCardWidget extends StatelessWidget {
  const ActivityCardWidget({
    super.key,
    required this.activity,
    required this.members,
    this.onToggleComplete,
    this.currentUserId,
  });

  final ActivityModel activity;
  final List<MemberModel> members;
  final void Function(String memberId)? onToggleComplete;
  final String? currentUserId;

  @override
  Widget build(BuildContext context) {
    final memberIds = members.map((m) => m.id).toList();
    final completionPct = (activity.completionRate(memberIds) * 100).round();

    return Container(
      margin: const EdgeInsets.only(bottom: space10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(space15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title row
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: activity.difficultyColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    activity.icon,
                    color: activity.difficultyColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: space10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(activity.title, style: AppText.bodyS),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          _Badge(
                            label: activity.frequencyLabel,
                            color: AppColors.app,
                          ),
                          const SizedBox(width: space5),
                          _Badge(
                            label: activity.difficultyLabel,
                            color: activity.difficultyColor,
                          ),
                          const SizedBox(width: space5),
                          _Badge(
                            label: '${activity.points} pts',
                            color: Colors.amber.shade700,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  '$completionPct%',
                  style: AppText.bodyS.copyWith(
                    color: activity.difficultyColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: space10),

            // Progress bar
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: activity.completionRate(memberIds),
                minHeight: 6,
                backgroundColor: AppColors.grey1,
                valueColor: AlwaysStoppedAnimation(activity.difficultyColor),
              ),
            ),
            const SizedBox(height: space10),

            // Member completion avatars
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: members.map((member) {
                final done = activity.memberCompletions[member.id] == true;
                return GestureDetector(
                  onTap: onToggleComplete != null
                      ? () => onToggleComplete!(member.id)
                      : null,
                  child: _MemberDot(member: member, completed: done),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _MemberDot extends StatelessWidget {
  const _MemberDot({required this.member, required this.completed});
  final MemberModel member;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: '${member.name}: ${completed ? "Done ✓" : "Pending"}',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: completed ? member.avatarColor : AppColors.grey1,
          border: Border.all(
            color: completed ? member.avatarColor : AppColors.grey,
            width: 2,
          ),
          boxShadow: completed
              ? [
                  BoxShadow(
                    color: member.avatarColor.withValues(alpha: 0.35),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: completed
              ? const Icon(Icons.check, size: 16, color: Colors.white)
              : Text(
                  member.avatarEmoji,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.grey,
                  ),
                ),
        ),
      ),
    );
  }
}
