import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/vibes/vibes_cubit.dart';
import '../../cubit/vibes/vibes_state.dart';
import '../../models/vibes/vibes_model.dart';
import '../../public/helpers/init_getit.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import 'widget/activity_card_widget.dart';
import 'widget/add_activity_bottom_sheet.dart';
import 'widget/leaderboard_widget.dart';
import 'widget/member_card_widget.dart';

class GroupDetailsPage extends StatefulWidget {
  const GroupDetailsPage({super.key, required this.group});
  final GroupModel group;

  @override
  State<GroupDetailsPage> createState() => _GroupDetailsPageState();
}

class _GroupDetailsPageState extends State<GroupDetailsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<VibesCubit>(),
      child: BlocBuilder<VibesCubit, VibesState>(
        builder: (context, state) {
          // Always read the freshest version of this group from state
          final group = state.groups.firstWhere(
            (g) => g.id == widget.group.id,
            orElse: () => widget.group,
          );
          final cubit = context.read<VibesCubit>();

          return Scaffold(
            backgroundColor: AppColors.bg,
            body: NestedScrollView(
              headerSliverBuilder: (context, innerBoxIsScrolled) => [
                _GroupSliverAppBar(group: group),
              ],
              body: Column(
                children: [
                  // Tab bar
                  Container(
                    color: AppColors.bg,
                    child: TabBar(
                      controller: _tabController,
                      labelStyle: AppText.bodyS,
                      unselectedLabelStyle: AppText.greyS,
                      labelColor: group.groupColor,
                      unselectedLabelColor: AppColors.grey,
                      indicatorColor: group.groupColor,
                      indicatorWeight: 3,
                      tabs: const [
                        Tab(text: 'Activities'),
                        Tab(text: 'Members'),
                        Tab(text: 'Competition'),
                      ],
                    ),
                  ),
                  // Tab content
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _ActivitiesTab(group: group, cubit: cubit),
                        _MembersTab(group: group),
                        LeaderboardWidget(group: group),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButton: _tabController.index == 0
                ? FloatingActionButton.extended(
                    backgroundColor: group.groupColor,
                    onPressed: () => showAddActivitySheet(
                      context,
                      onSave: (activity) =>
                          cubit.addActivityToNewGroup(activity),
                    ),
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: Text('Add Activity', style: AppText.whiteS),
                  )
                : null,
          );
        },
      ),
    );
  }
}

// ── Sliver app bar ──────────────────────────────────────────────────────────

class _GroupSliverAppBar extends StatelessWidget {
  const _GroupSliverAppBar({required this.group});
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: group.groupColor,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () => Navigator.of(context).pop(),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.share_outlined, color: Colors.white),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.more_vert, color: Colors.white),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                group.groupColor,
                group.groupColor.withValues(alpha: 0.7),
                AppColors.bg,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                space20,
                space5,
                space20,
                space20,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Group emoji circle
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.2),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.5),
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            group.groupEmoji,
                            style: const TextStyle(fontSize: 28),
                          ),
                        ),
                      ),
                      const SizedBox(width: space15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              group.name,
                              style: AppText.whiteL,
                            ),
                            Text(
                              group.description,
                              style: AppText.whiteS.copyWith(
                                fontWeight: FontWeight.normal,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: space10),
                  // Quick stats
                  Row(
                    children: [
                      _QuickStat(
                        icon: Icons.group_outlined,
                        label: '${group.members.length}',
                        sub: 'Members',
                      ),
                      const SizedBox(width: space15),
                      _QuickStat(
                        icon: Icons.bolt_outlined,
                        label: '${group.activities.length}',
                        sub: 'Activities',
                      ),
                      const SizedBox(width: space15),
                      _QuickStat(
                        icon: Icons.trending_up,
                        label:
                            '${(group.completionRate * 100).round()}%',
                        sub: 'Done',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickStat extends StatelessWidget {
  const _QuickStat({
    required this.icon,
    required this.label,
    required this.sub,
  });
  final IconData icon;
  final String label;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white70, size: 16),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            Text(
              sub,
              style: const TextStyle(color: Colors.white70, fontSize: 11),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Activities tab ──────────────────────────────────────────────────────────

class _ActivitiesTab extends StatelessWidget {
  const _ActivitiesTab({required this.group, required this.cubit});
  final GroupModel group;
  final VibesCubit cubit;

  @override
  Widget build(BuildContext context) {
    if (group.activities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('⚡', style: TextStyle(fontSize: 48)),
            const SizedBox(height: space10),
            Text('No activities yet', style: AppText.greyM),
            const SizedBox(height: space5),
            Text('Tap + to add the first one', style: AppText.greyS),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(space15),
      itemCount: group.activities.length,
      itemBuilder: (context, i) => ActivityCardWidget(
        activity: group.activities[i],
        members: group.members,
        onToggleComplete: (memberId) => cubit.toggleMemberActivity(
          groupId: group.id,
          activityId: group.activities[i].id,
          memberId: memberId,
        ),
      ),
    );
  }
}

// ── Members tab ─────────────────────────────────────────────────────────────

class _MembersTab extends StatelessWidget {
  const _MembersTab({required this.group});
  final GroupModel group;

  @override
  Widget build(BuildContext context) {
    if (group.members.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('👥', style: TextStyle(fontSize: 48)),
            const SizedBox(height: space10),
            Text('No members yet', style: AppText.greyM),
          ],
        ),
      );
    }

    final ranked = group.rankedMembers;

    return ListView.builder(
      padding: const EdgeInsets.all(space15),
      itemCount: ranked.length,
      itemBuilder: (context, i) =>
          MemberCardWidget(member: ranked[i], rank: i + 1),
    );
  }
}
