import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/vibes/vibes_cubit.dart';
import '../../cubit/vibes/vibes_state.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import 'add_group_page.dart';
import 'group_details_page.dart';
import 'widget/group_card_widget.dart';

class VibesPage extends StatefulWidget {
  const VibesPage({super.key});

  @override
  State<VibesPage> createState() => _VibesPageState();
}

class _VibesPageState extends State<VibesPage> {
  bool _searchVisible = false;
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<VibesCubit>().loadGroups();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VibesCubit, VibesState>(
      builder: (context, state) {
        final cubit = context.read<VibesCubit>();

        return Scaffold(
          backgroundColor: AppColors.bg,
          appBar: AppBar(
            backgroundColor: AppColors.bg,
            elevation: 0,
            title: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _searchVisible
                  ? TextField(
                      key: const ValueKey('search'),
                      controller: _searchCtrl,
                      autofocus: true,
                      onChanged: cubit.updateSearch,
                      decoration: InputDecoration(
                        hintText: 'Search groups...',
                        border: InputBorder.none,
                        hintStyle: AppText.greyS,
                      ),
                      style: AppText.bodyS,
                    )
                  : Text(
                      'Vibes',
                      key: const ValueKey('title'),
                      style: AppText.bodyL,
                    ),
            ),
            actions: [
              IconButton(
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    _searchVisible ? Icons.close : Icons.search,
                    key: ValueKey(_searchVisible),
                    color: AppColors.black,
                  ),
                ),
                onPressed: () {
                  setState(() => _searchVisible = !_searchVisible);
                  if (!_searchVisible) {
                    _searchCtrl.clear();
                    cubit.clearSearch();
                  }
                },
              ),
              IconButton(
                icon: Icon(Icons.add_circle_outline, color: AppColors.app),
                onPressed: () => _openAddGroup(context),
              ),
            ],
          ),
          body: _buildBody(state, cubit, context),
        );
      },
    );
  }

  Widget _buildBody(VibesState state, VibesCubit cubit, BuildContext context) {
    if (state.isLoading) return _LoadingShimmer();

    final groups = state.filteredGroups;

    if (groups.isEmpty) {
      return _EmptyState(
        isSearch: state.searchQuery.isNotEmpty,
        onAdd: () => _openAddGroup(context),
      );
    }

    return RefreshIndicator(
      color: AppColors.app,
      onRefresh: () async => cubit.loadGroups(),
      child: ListView.builder(
        padding: const EdgeInsets.all(space15),
        itemCount: groups.length,
        itemBuilder: (_, i) {
          return AnimatedOpacity(
            opacity: 1,
            duration: Duration(milliseconds: 300 + i * 60),
            child: GroupCardWidget(
              group: groups[i],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => GroupDetailsPage(group: groups[i]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _openAddGroup(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AddGroupPage()));
  }
}

class _LoadingShimmer extends StatefulWidget {
  @override
  State<_LoadingShimmer> createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<_LoadingShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(space15),
      itemCount: 4,
      itemBuilder: (context2, index2) => AnimatedBuilder(
        animation: _anim,
        builder: (context3, child2) => Container(
          margin: const EdgeInsets.only(bottom: space15),
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color.lerp(AppColors.grey1, AppColors.grey, _anim.value),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isSearch, required this.onAdd});
  final bool isSearch;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(isSearch ? '🔍' : '🎯', style: const TextStyle(fontSize: 56)),
          const SizedBox(height: space15),
          Text(
            isSearch ? 'No groups found' : 'No groups yet',
            style: AppText.bodyM,
          ),
          const SizedBox(height: space5),
          Text(
            isSearch ? 'Try a different keyword' : 'Create your first group!',
            style: AppText.greyS,
          ),
          if (!isSearch) ...[
            const SizedBox(height: space20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.app,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: space20,
                  vertical: space10,
                ),
              ),
              onPressed: onAdd,
              icon: const Icon(Icons.add, color: Colors.white),
              label: Text('Create Group', style: AppText.whiteS),
            ),
          ],
        ],
      ),
    );
  }
}
