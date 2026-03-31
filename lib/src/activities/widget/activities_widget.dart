import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/activity/activity_cubit.dart';
import '../../../models/activities/activity/activity_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/status_widget.dart';
import '../../widget/text_value_widget.dart';

class ActivitiesWidget extends StatelessWidget {
  const ActivitiesWidget({super.key, this.item});
  final ActivityModel? item;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      onTap: () =>
          context.read<ActivityCubit>().onSelectedActivity(context, 1, item),
      child: Column(
        spacing: space10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // PubTextStyle('TDP-1138', style: AppText.labelS),
                    PubTextStyle(item?.subject, style: AppText.bodyL),
                  ],
                ),
              ),
              StatusWidget(status: item?.status, date: item?.dueDate),
            ],
          ),
          TextValueWidget(text: '${Strings.dueDate}: ', value: item?.dueDate),
          TextValueWidget(
            text: '${Strings.assignedTo}: ',
            value: item?.assigneeName,
          ),
          Wrap(
            spacing: space15,
            runSpacing: space15,
            children: [
              if (item?.qcTicketId != null)
                StatusWidget(
                  status: '${Strings.qcTicket} - ${item?.qcTicketId}',
                  color: AppColors.orange,
                  onTap: () => context.read<ActivityCubit>().onSelectedActivity(
                    context,
                    2,
                    item,
                  ),
                ),
              if (item?.designId != null)
                StatusWidget(
                  status: '${Strings.designTicke} - ${item?.designId}',
                  color: AppColors.green,
                  onTap: () => context.read<ActivityCubit>().onSelectedActivity(
                    context,
                    3,
                    item,
                  ),
                ),
              if (item?.requirementId != null)
                StatusWidget(
                  status: '${Strings.reqTicket} - ${item?.requirementId}',
                  color: AppColors.app,
                  onTap: () => context.read<ActivityCubit>().onSelectedActivity(
                    context,
                    4,
                    item,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
