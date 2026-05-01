import 'package:flutter/material.dart';

import '../../../models/vibes/vibes_model.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import 'member_card_widget.dart';

class PodiumWidget extends StatefulWidget {
  const PodiumWidget({super.key, required this.rankedMembers});
  final List<MemberModel> rankedMembers;

  @override
  State<PodiumWidget> createState() => _PodiumWidgetState();
}

class _PodiumWidgetState extends State<PodiumWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Animation<double> _slideUp;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideUp = Tween<double>(begin: 40, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.rankedMembers.isEmpty) return const SizedBox.shrink();

    final top3 = widget.rankedMembers.take(3).toList();
    // Order: 2nd, 1st, 3rd on screen
    final displayOrder = <MemberModel?>[];
    if (top3.length >= 2) displayOrder.add(top3[1]);
    if (top3.isNotEmpty) displayOrder.add(top3[0]);
    if (top3.length >= 3) displayOrder.add(top3[2]);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeIn.value,
          child: Transform.translate(
            offset: Offset(0, _slideUp.value),
            child: child,
          ),
        );
      },
      child: Column(
        children: [
          // Crown for 1st place
          if (top3.isNotEmpty) _CrownBanner(member: top3.first),
          const SizedBox(height: space10),

          // Podium stands
          SizedBox(
            height: 220,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(displayOrder.length, (i) {
                final member = displayOrder[i];
                if (member == null) return const SizedBox(width: 10);

                final isFirst = member == top3[0];
                final isSecond = top3.length > 1 && member == top3[1];
                // isThird is implied

                final podiumHeight = isFirst ? 130.0 : (isSecond ? 100.0 : 80.0);
                final medal = isFirst ? '🥇' : (isSecond ? '🥈' : '🥉');
                final podiumColor = isFirst
                    ? const Color(0xFFFFD700)
                    : isSecond
                    ? const Color(0xFFC0C0C0)
                    : const Color(0xFFCD7F32);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Medal
                      Text(medal, style: const TextStyle(fontSize: 20)),
                      const SizedBox(height: 4),
                      // Avatar
                      MemberAvatarWidget(
                        member: member,
                        size: isFirst ? 56 : 46,
                        showName: true,
                      ),
                      const SizedBox(height: 6),
                      // Points
                      Text(
                        '${member.totalPoints}',
                        style: AppText.bodyS.copyWith(
                          color: podiumColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      // Stand
                      Container(
                        width: isFirst ? 90 : 80,
                        height: podiumHeight,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [podiumColor, podiumColor.withValues(alpha: 0.6)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(12),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            isFirst ? '1st' : (isSecond ? '2nd' : '3rd'),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _CrownBanner extends StatelessWidget {
  const _CrownBanner({required this.member});
  final MemberModel member;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: space20),
      padding: const EdgeInsets.symmetric(horizontal: space15, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFFFD700).withValues(alpha: 0.2),
            const Color(0xFFFFA500).withValues(alpha: 0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFFD700).withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('👑', style: TextStyle(fontSize: 20)),
          const SizedBox(width: space10),
          Column(
            children: [
              Text('This Week\'s Champion', style: AppText.greyS),
              Text(
                member.name,
                style: AppText.bodyM.copyWith(color: const Color(0xFFFFD700)),
              ),
            ],
          ),
          const SizedBox(width: space10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '${member.totalPoints} pts',
              style: const TextStyle(
                color: Color(0xFFFFD700),
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
