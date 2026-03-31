import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/time sheet/time_sheet_cubit.dart';
import '../../cubit/time sheet/time_sheet_state.dart';
import '../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/publice_list_view.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'widget/time_sheet_widget.dart';

class TeamTimeSheetDetailsScreen extends StatelessWidget {
  const TeamTimeSheetDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: Strings.timeSheetDetails),
      body: BlocBuilder<TimeSheetCubit, TimeSheetState>(
        builder: (context, stateTimeSheet) => PublicListView<TimeSheetModel>(
          condition: stateTimeSheet.timeSheetList.isNotEmpty,
          isLoading:
              stateTimeSheet.timeSheetLoading ||
              stateTimeSheet.updateManagerTimeSheetLoading,
          onRefresh: () => context.read<TimeSheetCubit>().getTimeSheet(),
          items: stateTimeSheet.timeSheetList,
          itemBuilder: (BuildContext context, item, int index) {
            return TimeSheetWidget(item: item, myTimesheet: false);
          },
        ),
      ),
    );
  }
}
