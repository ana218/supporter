import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/activity/activity_cubit.dart';
import '../../../cubit/activity/activity_state.dart';
import '../../../models/publice_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../widget/app_form_widget.dart';

class ActivityFilterWidget extends StatelessWidget {
  const ActivityFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ActivityCubit, ActivityState>(
      builder: (context, stateActivity) {
        return Column(
          spacing: space15,
          children: [
            AppFormWidget(
              // text: Strings.type,
              hint: Strings.type,
              value: stateActivity.taskType?.title,
              items: activityTypeList.map((e) => e?.title).toList(),
              newValue: (val) {
                final item = activityTypeList.firstWhere(
                  (e) => e?.title == val,
                );
                context.read<ActivityCubit>().updateData(taskType: item);
              },
            ),
            AppFormWidget(
              // text: Strings.completion,
              hint: Strings.completion,
              value: stateActivity.filterCompletion?.title,
              items: completionList.map((e) => e?.title).toList(),
              newValue: (val) {
                final item = completionList.firstWhere((e) => e?.title == val);
                context.read<ActivityCubit>().updateData(
                  filterCompletion: item,
                );
              },
            ),

            Row(
              spacing: space15,
              children: [
                Expanded(
                  child: CustomButton(
                    text: Strings.reset,
                    buttonColor: AppColors.orange,
                    ontap: () => context.read<ActivityCubit>().updateData(
                      resetFilterActivityList: true,
                    ),
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    text: Strings.search,
                    ontap: () => context.read<ActivityCubit>().filterActivity(),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
