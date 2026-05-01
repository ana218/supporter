import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/vibes/vibes_cubit.dart';
import '../../cubit/vibes/vibes_state.dart';
import '../../models/vibes/vibes_model.dart';
import '../../public/helpers/init_getit.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import 'widget/add_activity_bottom_sheet.dart';

class AddGroupPage extends StatefulWidget {
  const AddGroupPage({super.key});

  @override
  State<AddGroupPage> createState() => _AddGroupPageState();
}

class _AddGroupPageState extends State<AddGroupPage> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<VibesCubit>(),
      child: BlocBuilder<VibesCubit, VibesState>(
        builder: (context, state) {
          final cubit = context.read<VibesCubit>();

          return Scaffold(
            backgroundColor: AppColors.bg,
            appBar: AppBar(
              backgroundColor: AppColors.bg,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.close, color: AppColors.black),
                onPressed: () {
                  cubit.resetNewGroupForm();
                  Navigator.of(context).pop();
                },
              ),
              title: Text('New Group', style: AppText.bodyM),
              actions: [
                TextButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      cubit.createGroup(context);
                    }
                  },
                  child: Text('Create', style: AppText.titleS),
                ),
              ],
            ),
            body: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(space20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Emoji + Color row
                    _EmojiColorPicker(state: state, cubit: cubit),
                    const SizedBox(height: space20),

                    // Group name
                    _SectionLabel('Group Name *'),
                    const SizedBox(height: space5),
                    TextFormField(
                      controller: _nameCtrl,
                      onChanged: cubit.updateNewGroupName,
                      validator: (v) =>
                          (v == null || v.trim().isEmpty)
                              ? 'Name is required'
                              : null,
                      decoration: _inputDecoration('e.g. Morning Warriors'),
                    ),
                    const SizedBox(height: space15),

                    // Description
                    _SectionLabel('Description'),
                    const SizedBox(height: space5),
                    TextFormField(
                      controller: _descCtrl,
                      onChanged: cubit.updateNewGroupDesc,
                      maxLines: 3,
                      decoration:
                          _inputDecoration('What is this group about?'),
                    ),
                    const SizedBox(height: space20),

                    // Members
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _SectionLabel('Add Members'),
                        Text(
                          '${state.selectedMemberIds.length} selected',
                          style: AppText.greyS.copyWith(
                            color: AppColors.app,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: space10),
                    _MemberSelector(state: state, cubit: cubit),
                    const SizedBox(height: space20),

                    // Activities
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _SectionLabel('Activities'),
                        TextButton.icon(
                          onPressed: () => showAddActivitySheet(
                            context,
                            onSave: cubit.addActivityToNewGroup,
                          ),
                          icon: Icon(
                            Icons.add_circle_outline,
                            color: AppColors.app,
                            size: 18,
                          ),
                          label: Text('Add', style: AppText.titleS),
                        ),
                      ],
                    ),
                    if (state.newActivities.isEmpty)
                      _EmptyActivitiesHint(cubit: cubit, context: context)
                    else
                      _NewActivitiesList(state: state, cubit: cubit),
                    const SizedBox(height: space20),

                    // Create button
                    _GradientCreateButton(
                      onTap: () {
                        if (_formKey.currentState?.validate() == true) {
                          cubit.createGroup(context);
                        }
                      },
                    ),
                    const SizedBox(height: space20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppText.greyS,
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.app, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.red, width: 1.5),
      ),
    );
  }
}

// ── Section label ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppText.greyM);
  }
}

// ── Emoji + Color picker ─────────────────────────────────────────────────────

class _EmojiColorPicker extends StatelessWidget {
  const _EmojiColorPicker({required this.state, required this.cubit});
  final VibesState state;
  final VibesCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Preview circle
        Center(
          child: Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  state.newGroupColor,
                  state.newGroupColor.withValues(alpha: 0.6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: state.newGroupColor.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Center(
              child: Text(
                state.newGroupEmoji,
                style: const TextStyle(fontSize: 36),
              ),
            ),
          ),
        ),
        const SizedBox(height: space15),

        // Emoji row
        _SectionLabel('Choose Emoji'),
        const SizedBox(height: space5),
        SizedBox(
          height: 48,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: VibesDummyData.groupEmojis.length,
            itemBuilder: (_, i) {
              final emoji = VibesDummyData.groupEmojis[i];
              final selected = emoji == state.newGroupEmoji;
              return GestureDetector(
                onTap: () => cubit.updateNewGroupEmoji(emoji),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(right: 8),
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: selected
                        ? state.newGroupColor.withValues(alpha: 0.15)
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected
                          ? state.newGroupColor
                          : AppColors.grey,
                      width: selected ? 2 : 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: space15),

        // Color row
        _SectionLabel('Choose Color'),
        const SizedBox(height: space5),
        SizedBox(
          height: 44,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: VibesDummyData.groupColors.length,
            itemBuilder: (_, i) {
              final color = VibesDummyData.groupColors[i];
              final selected = color == state.newGroupColor;
              return GestureDetector(
                onTap: () => cubit.updateNewGroupColor(color),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(right: 10),
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? AppColors.black : Colors.transparent,
                      width: 2.5,
                    ),
                    boxShadow: selected
                        ? [
                            BoxShadow(
                              color: color.withValues(alpha: 0.5),
                              blurRadius: 8,
                              spreadRadius: 1,
                            ),
                          ]
                        : null,
                  ),
                  child: selected
                      ? const Icon(Icons.check, color: Colors.white, size: 16)
                      : null,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ── Member selector ──────────────────────────────────────────────────────────

class _MemberSelector extends StatelessWidget {
  const _MemberSelector({required this.state, required this.cubit});
  final VibesState state;
  final VibesCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: VibesDummyData.allMembers.map((member) {
        final selected = state.selectedMemberIds.contains(member.id);
        return GestureDetector(
          onTap: () => cubit.toggleMemberSelection(member.id),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: selected
                  ? member.avatarColor.withValues(alpha: 0.15)
                  : AppColors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: selected ? member.avatarColor : AppColors.grey,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? member.avatarColor : AppColors.grey1,
                  ),
                  child: Center(
                    child: Text(
                      member.avatarEmoji,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color:
                            selected ? Colors.white : AppColors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  member.name.split(' ').first,
                  style: AppText.bodyS.copyWith(
                    color:
                        selected ? member.avatarColor : AppColors.black,
                  ),
                ),
                if (selected) ...[
                  const SizedBox(width: 4),
                  Icon(
                    Icons.check_circle,
                    size: 14,
                    color: member.avatarColor,
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── New activities list ──────────────────────────────────────────────────────

class _NewActivitiesList extends StatelessWidget {
  const _NewActivitiesList({required this.state, required this.cubit});
  final VibesState state;
  final VibesCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: state.newActivities.map((activity) {
        return Container(
          margin: const EdgeInsets.only(bottom: space10),
          padding: const EdgeInsets.symmetric(
            horizontal: space15,
            vertical: space10,
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.grey),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: activity.difficultyColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  activity.icon,
                  color: activity.difficultyColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: space10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(activity.title, style: AppText.bodyS),
                    Row(
                      children: [
                        Text(
                          activity.frequencyLabel,
                          style: AppText.greyS,
                        ),
                        const SizedBox(width: 6),
                        Text('·', style: AppText.greyS),
                        const SizedBox(width: 6),
                        Text(
                          activity.difficultyLabel,
                          style: AppText.greyS.copyWith(
                            color: activity.difficultyColor,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text('·', style: AppText.greyS),
                        const SizedBox(width: 6),
                        Text(
                          '${activity.points} pts',
                          style: AppText.greyS.copyWith(
                            color: Colors.amber.shade700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.remove_circle_outline,
                  color: AppColors.red,
                  size: 20,
                ),
                onPressed: () => cubit.removeActivityFromNewGroup(activity.id),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ── Empty activities hint ─────────────────────────────────────────────────────

class _EmptyActivitiesHint extends StatelessWidget {
  const _EmptyActivitiesHint({required this.cubit, required this.context});
  final VibesCubit cubit;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showAddActivitySheet(
        context,
        onSave: cubit.addActivityToNewGroup,
      ),
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.app.withValues(alpha: 0.3),
            style: BorderStyle.solid,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle_outline, color: AppColors.app, size: 24),
              const SizedBox(height: 4),
              Text('Tap to add activities', style: AppText.greyS),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Gradient create button ───────────────────────────────────────────────────

class _GradientCreateButton extends StatelessWidget {
  const _GradientCreateButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.app, AppColors.third],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.app.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: onTap,
          icon: const Icon(Icons.rocket_launch_outlined, color: Colors.white),
          label: Text('Create Group', style: AppText.whiteM),
        ),
      ),
    );
  }
}
