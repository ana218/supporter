import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../../public/routes/routes.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/date_time_format.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/status_widget.dart';
import 'time_sheet_menu_action_widget.dart';

class TimeSheetWidget extends StatelessWidget {
  const TimeSheetWidget({super.key, this.item, this.myTimesheet = true});
  final TimeSheetModel? item;
  final bool myTimesheet;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      onTap: () {
        context.read<TimeSheetCubit>().updateData(timeSheetSelect: item);
        Navigation.push(context, AppRoutes.timeSheetDetailsScreen);
      },
      child: Column(
        spacing: space10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: space15,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: PubTextStyle(
                  item?.activityName ?? item?.timeActivityName,
                  style: AppText.bodyL,
                ),
              ),
              if (item?.status != 'S' || Strings.userModel?.isManager == "Y")
                TimeSheetMenuActionWidget(item: item, myTimesheet: myTimesheet),
            ],
          ),
          Wrap(
            spacing: space15,
            runSpacing: space15,
            children: [
              Row(
                spacing: space5,
                mainAxisSize: MainAxisSize.min,
                children: [
                  PubTextStyle(Strings.hours, style: AppText.labelS),
                  PubTextStyle(item?.hours.toString()),
                ],
              ),
              Row(
                spacing: space5,
                mainAxisSize: MainAxisSize.min,
                children: [
                  PubTextStyle(Strings.dueDate, style: AppText.labelS),
                  PubTextStyle(item?.dayDate),
                ],
              ),
              if (item?.managerInputHours != null)
                Row(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PubTextStyle(Strings.hoursManager, style: AppText.labelS),
                    PubTextStyle(item?.managerInputHours.toString()),
                  ],
                ),
            ],
          ),
          if (item?.managerComments?.isNotEmpty ?? false)
            Column(
              spacing: space15,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PubTextStyle(Strings.commentManager, style: AppText.labelS),
                PubTextStyle(item?.managerComments),
              ],
            ),
          Row(
            spacing: space10,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PubTextStyle(
                DateTimeFormat.formatDate(
                  item?.createdOn,
                  format: Strings.dateFormat,
                ),
                style: AppText.labelM,
              ),
              StatusWidget(status: item?.status),
            ],
          ),
        ],
      ),
    );
  }
}
