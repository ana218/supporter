import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../cubit/time sheet/time_sheet_state.dart';
import '../../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../../public/routes/routes.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../widget/time_sheet_widget.dart';
import 'week_ranges_view.dart';

class TimeSheetListView extends StatelessWidget {
  const TimeSheetListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            Row(
              children: [
                Expanded(flex: 4, child: WeekRangesView()),
                Expanded(
                  flex: 1,
                  child: BlocBuilder<TimeSheetCubit, TimeSheetState>(
                    builder: (context, state) {
                      final cubit = context.read<TimeSheetCubit>();
                      return CustomButton(
                        text: Strings.submitAll,
                        buttonColor: AppColors.orange,
                        condation: state.submitLoading,
                        ontap: () {
                          cubit.submitTimeSheet(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
            Expanded(
              child: BlocBuilder<TimeSheetCubit, TimeSheetState>(
                builder: (context, stateTimeSheet) =>
                    PublicListView<TimeSheetModel>(
                      condition: stateTimeSheet.timeSheetList.isNotEmpty,
                      isLoading:
                          stateTimeSheet.timeSheetLoading ||
                          stateTimeSheet.submitLoading ||
                          stateTimeSheet.deleteTimeSheetLoading,
                      onRefresh: () =>
                          context.read<TimeSheetCubit>().getTimeSheet(),
                      items: stateTimeSheet.timeSheetList,
                      itemBuilder: (BuildContext context, item, int index) {
                        return TimeSheetWidget(item: item);
                      },
                    ),
              ),
            ),
            SizedBox(height: space20),
          ],
        ),
        Positioned(
          right: space10,
          bottom: 40,
          child: FloatingActionButton(
            backgroundColor: AppColors.app,
            child: Icon(Icons.add, color: AppColors.whiteColor),
            onPressed: () =>
                Navigation.push(context, AppRoutes.addTimeSheetScreen),
          ),
        ),
      ],
    );
  }
}
