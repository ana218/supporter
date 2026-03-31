import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/time sheet/time_sheet_cubit.dart';
import '../../cubit/time sheet/time_sheet_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_container_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import '../widget/pub_text_style.dart';
import '../widget/row_with_expand_value_widget.dart';
import '../widget/status_widget.dart';

class TimeSheetDetailsScreen extends StatelessWidget {
  const TimeSheetDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: Strings.timeSheetDetails),
      body: BlocBuilder<TimeSheetCubit, TimeSheetState>(
        builder: (context, stateTimeSheet) => SingleChildScrollView(
          child: CustomContainerWidget(
            margin: space15,
            child: Column(
              spacing: space10,
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RowWithExpandValueWidget(
                  title: Strings.comments,
                  value: stateTimeSheet.timeSheetSelect?.comments,
                ),
                RowWithExpandValueWidget(
                  title: Strings.assignee,
                  value: stateTimeSheet.timeSheetSelect?.createdBy,
                ),
                RowWithExpandValueWidget(
                  title: Strings.status,
                  valueWidget: Row(
                    children: [
                      StatusWidget(
                        status: stateTimeSheet.timeSheetSelect?.status,
                      ),
                    ],
                  ),
                ),
                RowWithExpandValueWidget(
                  title: Strings.hours,
                  value: stateTimeSheet.timeSheetSelect?.hours.toString(),
                ),
                RowWithExpandValueWidget(
                  title: Strings.managerHours,
                  value: stateTimeSheet.timeSheetSelect?.managerInputHours
                      .toString(),
                ),
                Column(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PubTextStyle(Strings.comments, style: AppText.labelS),
                    PubTextStyle(stateTimeSheet.timeSheetSelect?.comments),
                  ],
                ),
                Column(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PubTextStyle(
                      Strings.managerComments,
                      style: AppText.labelS,
                    ),
                    PubTextStyle(
                      stateTimeSheet.timeSheetSelect?.managerComments,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
