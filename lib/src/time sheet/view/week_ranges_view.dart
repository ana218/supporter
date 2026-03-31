import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../cubit/time sheet/time_sheet_state.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/theme.dart';
import '../../widget/app_form_widget.dart';

class WeekRangesView extends StatefulWidget {
  const WeekRangesView({super.key});

  @override
  State<WeekRangesView> createState() => _WeekRangesViewState();
}

class _WeekRangesViewState extends State<WeekRangesView> {
  @override
  void initState() {
    context.read<TimeSheetCubit>().getWeekRanges();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TimeSheetCubit, TimeSheetState>(
      listener: (context, state) {},
      builder: (context, stateTimeSheet) {
        final cubit = context.read<TimeSheetCubit>();
        return Padding(
          padding: const EdgeInsets.all(space15),
          child: AppFormWidget(
            hint: Strings.weekRanges,
            value: stateTimeSheet.weekRangesSelect?.display,
            closeKeyBoard: true,
            items: stateTimeSheet.weekRangesList
                .map((e) => e?.display)
                .toList(),
            newValue: (val) {
              final week = stateTimeSheet.weekRangesList.firstWhere(
                (e) => e?.display == val,
              );
              cubit.updateData(weekRangesSelect: week);
              cubit.getTimeSheet();
            },
          ),
        );
      },
    );
  }
}
