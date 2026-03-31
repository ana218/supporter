import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/activity/activity_cubit.dart';
import '../../../cubit/activity/activity_state.dart';
import '../../../models/activities/activity/activity_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/row_with_expand_value_widget.dart';

class ActivityDetailsDataView extends StatelessWidget {
  const ActivityDetailsDataView({super.key, this.item});
  final ActivityModel? item;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PubTextStyle(Strings.activityData, style: AppText.bodyL),
            if (item?.status != 'D')
              BlocBuilder<ActivityCubit, ActivityState>(
                builder: (context, state) {
                  final cubit = context.read<ActivityCubit>();
                  return CustomButton(
                    width: 100,
                    height: 40,
                    text: Strings.done,
                    buttonColor: AppColors.green,
                    condation: state.updateLoading,
                    ontap: () => cubit.updateStatus(context),
                  );
                },
              ),
          ],
        ),
        CustomContainerWidget(
          child: Column(
            spacing: space10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowWithExpandValueWidget(
                title: Strings.subject,
                value: item?.subject,
              ),
              RowWithExpandValueWidget(
                title: Strings.initiative,
                value: item?.initiativeType,
              ),
              RowWithExpandValueWidget(
                title: Strings.status,
                value: item?.status,
              ),
              RowWithExpandValueWidget(
                title: Strings.projectService,
                value: '',
              ),
              RowWithExpandValueWidget(
                title: Strings.dueDate,
                value: item?.dueDate,
              ),
              RowWithExpandValueWidget(
                title: Strings.expectedDays,
                value: item?.expectedEffortDays.toString(),
              ),
              RowWithExpandValueWidget(
                title: Strings.assignee,
                value: item?.assigneeName.toString(),
              ),
              Column(
                spacing: space5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PubTextStyle(Strings.description, style: AppText.labelS),
                  PubTextStyle(item?.notes, isHTML: true),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
