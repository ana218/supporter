import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/vibes/vibes_cubit.dart';
import '../../../cubit/vibes/vibes_state.dart';
import '../../../models/vibes/vibes_model.dart';
import '../../../public/helpers/init_getit.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';

void showAddActivitySheet(
  BuildContext context, {
  required void Function(ActivityModel) onSave,
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => BlocProvider.value(
      value: getIt<VibesCubit>(),
      child: _AddActivitySheet(onSave: onSave),
    ),
  );
}

class _AddActivitySheet extends StatefulWidget {
  const _AddActivitySheet({required this.onSave});
  final void Function(ActivityModel) onSave;

  @override
  State<_AddActivitySheet> createState() => _AddActivitySheetState();
}

class _AddActivitySheetState extends State<_AddActivitySheet> {
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VibesCubit, VibesState>(
      builder: (context, state) {
        final cubit = context.read<VibesCubit>();

        return Container(
          decoration: BoxDecoration(
            color: AppColors.bg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.only(
            left: space20,
            right: space20,
            top: space20,
            bottom: MediaQuery.of(context).viewInsets.bottom + space20,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.grey,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: space15),

                Text('Add Activity', style: AppText.bodyL),
                const SizedBox(height: space20),

                // Activity name
                _SectionLabel('Activity Name'),
                const SizedBox(height: space5),
                TextField(
                  controller: _nameController,
                  onChanged: cubit.updateNewActivityName,
                  decoration: InputDecoration(
                    hintText: 'e.g. Morning Run',
                    filled: true,
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: space15,
                      vertical: space10,
                    ),
                  ),
                ),
                const SizedBox(height: space15),

                // Icon picker
                _SectionLabel('Icon'),
                const SizedBox(height: space5),
                _IconPickerGrid(
                  selected: state.newActivityIcon,
                  onSelect: cubit.updateNewActivityIcon,
                ),
                const SizedBox(height: space15),

                // Frequency toggle
                _SectionLabel('Frequency'),
                const SizedBox(height: space5),
                _FrequencyToggle(
                  value: state.newActivityFrequency,
                  onChange: cubit.updateNewActivityFrequency,
                ),
                const SizedBox(height: space15),

                // Difficulty selector
                _SectionLabel('Difficulty'),
                const SizedBox(height: space5),
                _DifficultySelector(
                  value: state.newActivityDifficulty,
                  onChange: cubit.updateNewActivityDifficulty,
                ),
                const SizedBox(height: space15),

                // Points slider
                _SectionLabel('Points: ${state.newActivityPoints}'),
                Slider(
                  value: state.newActivityPoints.toDouble(),
                  min: 5,
                  max: 100,
                  divisions: 19,
                  activeColor: AppColors.app,
                  label: '${state.newActivityPoints}',
                  onChanged: (v) => cubit.updateNewActivityPoints(v.round()),
                ),
                const SizedBox(height: space15),

                // Save button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.app, AppColors.third],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        final activity = cubit.buildAndResetActivity();
                        widget.onSave(activity);
                        Navigator.pop(context);
                      },
                      child: Text('Save Activity', style: AppText.whiteM),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppText.greyM);
  }
}

class _IconPickerGrid extends StatelessWidget {
  const _IconPickerGrid({required this.selected, required this.onSelect});
  final IconData selected;
  final void Function(IconData) onSelect;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: GridView.builder(
        scrollDirection: Axis.horizontal,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          childAspectRatio: 1,
        ),
        itemCount: VibesDummyData.activityIcons.length,
        itemBuilder: (_, i) {
          final icon = VibesDummyData.activityIcons[i];
          final isSelected = icon == selected;
          return GestureDetector(
            onTap: () => onSelect(icon),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.app.withValues(alpha: 0.15)
                    : AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? AppColors.app : AppColors.grey,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Icon(
                icon,
                size: 22,
                color: isSelected ? AppColors.app : AppColors.grey,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FrequencyToggle extends StatelessWidget {
  const _FrequencyToggle({required this.value, required this.onChange});
  final ActivityFrequency value;
  final void Function(ActivityFrequency) onChange;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: ActivityFrequency.values.map((freq) {
        final isSelected = freq == value;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChange(freq),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: space5),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.app : AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? AppColors.app : AppColors.grey,
                ),
              ),
              child: Center(
                child: Text(
                  freq == ActivityFrequency.daily ? 'Daily' : 'Weekly',
                  style: AppText.bodyS.copyWith(
                    color: isSelected ? Colors.white : AppColors.grey,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _DifficultySelector extends StatelessWidget {
  const _DifficultySelector({required this.value, required this.onChange});
  final ActivityDifficulty value;
  final void Function(ActivityDifficulty) onChange;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: ActivityDifficulty.values.map((diff) {
        final isSelected = diff == value;
        final activityModel = ActivityModel(
          id: '',
          title: '',
          icon: Icons.star,
          frequency: ActivityFrequency.daily,
          difficulty: diff,
          points: 0,
        );
        final color = activityModel.difficultyColor;

        return Expanded(
          child: GestureDetector(
            onTap: () => onChange(diff),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.only(right: space5),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withValues(alpha: 0.15)
                    : AppColors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? color : AppColors.grey,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Center(
                child: Text(
                  activityModel.difficultyLabel,
                  style: AppText.bodyS.copyWith(
                    color: isSelected ? color : AppColors.grey,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
