import 'package:flutter/material.dart';

import '../../../models/vibes/vibes_model.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';

class GroupCardWidget extends StatelessWidget {
  const GroupCardWidget({super.key, required this.group, required this.onTap});

  final GroupModel group;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final completionPct = (group.completionRate * 100).round();

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: space15),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: group.groupColor.withValues(alpha: 0.15),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header gradient band
              Container(
                height: 6,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      group.groupColor,
                      group.groupColor.withValues(alpha: 0.4),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(space15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top row: emoji avatar + name + arrow
                    Row(
                      children: [
                        _AvatarCircle(group: group),
                        const SizedBox(width: space10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(group.name, style: AppText.bodyM),
                              const SizedBox(height: 2),
                              Text(
                                group.description,
                                style: AppText.greyS,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: group.groupColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: space15),

                    // Stats row
                    Row(
                      children: [
                        _StatChip(
                          icon: Icons.group_outlined,
                          label: '${group.members.length} members',
                          color: group.groupColor,
                        ),
                        const SizedBox(width: space10),
                        _StatChip(
                          icon: Icons.bolt_outlined,
                          label: '${group.activities.length} activities',
                          color: group.groupColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: space10),

                    // Top performer chip
                    if (group.topPerformer != null)
                      _TopPerformerChip(
                        member: group.topPerformer!,
                        color: group.groupColor,
                      ),
                    const SizedBox(height: space10),

                    // Progress bar
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: group.completionRate,
                              minHeight: 8,
                              backgroundColor: AppColors.grey1,
                              valueColor: AlwaysStoppedAnimation(
                                group.groupColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: space10),
                        Text(
                          '$completionPct%',
                          style: AppText.bodyS.copyWith(
                            color: group.groupColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  const _AvatarCircle({required this.group});
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            group.groupColor,
            group.groupColor.withValues(alpha: 0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Text(group.groupEmoji, style: const TextStyle(fontSize: 22)),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(label, style: AppText.greyS.copyWith(color: color, fontSize: 12)),
        ],
      ),
    );
  }
}

class _TopPerformerChip extends StatelessWidget {
  const _TopPerformerChip({required this.member, required this.color});
  final MemberModel member;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.emoji_events_rounded, size: 14, color: Colors.amber),
        const SizedBox(width: 4),
        Text('Top: ', style: AppText.greyS),
        Text(
          '${member.name}  ${member.rankBadge}',
          style: AppText.greyS.copyWith(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          '${member.totalPoints} pts',
          style: AppText.greyS.copyWith(fontSize: 11),
        ),
      ],
    );
  }
}
