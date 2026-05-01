import 'package:flutter/material.dart';

import '../../../models/vibes/vibes_model.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';

class MemberCardWidget extends StatelessWidget {
  const MemberCardWidget({
    super.key,
    required this.member,
    required this.rank,
  });

  final MemberModel member;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: space10),
      padding: const EdgeInsets.all(space15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rank number
          SizedBox(
            width: 28,
            child: Text(
              '#$rank',
              style: AppText.greyS.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          // Avatar
          _MemberAvatar(member: member),
          const SizedBox(width: space10),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(member.name, style: AppText.bodyS),
                    const SizedBox(width: 4),
                    Text(member.rankBadge),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _InfoPill(
                      icon: Icons.bolt,
                      label: '${member.completedActivities} done',
                      color: AppColors.app,
                    ),
                    const SizedBox(width: 6),
                    _InfoPill(
                      icon: Icons.local_fire_department,
                      label: '${member.streakDays}d streak',
                      color: Colors.deepOrange,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Points badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  member.avatarColor,
                  member.avatarColor.withValues(alpha: 0.6),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${member.totalPoints} pts',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MemberAvatar extends StatelessWidget {
  const _MemberAvatar({required this.member});
  final MemberModel member;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            member.avatarColor,
            member.avatarColor.withValues(alpha: 0.6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: member.avatarColor.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          member.avatarEmoji,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 2),
        Text(label, style: TextStyle(fontSize: 11, color: color)),
      ],
    );
  }
}

// Compact avatar used in other widgets
class MemberAvatarWidget extends StatelessWidget {
  const MemberAvatarWidget({
    super.key,
    required this.member,
    this.size = 42,
    this.showName = false,
  });

  final MemberModel member;
  final double size;
  final bool showName;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                member.avatarColor,
                member.avatarColor.withValues(alpha: 0.6),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(
              member.avatarEmoji,
              style: TextStyle(
                fontSize: size * 0.32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        if (showName) ...[
          const SizedBox(height: 4),
          SizedBox(
            width: size + 16,
            child: Text(
              member.name.split(' ').first,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ],
    );
  }
}
