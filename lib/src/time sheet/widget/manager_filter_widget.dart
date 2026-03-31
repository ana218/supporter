import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../cubit/time sheet/time_sheet_state.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../widget/app_form_widget.dart';

class ManagerFilterWidget extends StatelessWidget {
  const ManagerFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimeSheetCubit, TimeSheetState>(
      builder: (context, stateTimeSheet) {
        final cubit = context.read<TimeSheetCubit>();
        return Column(
          spacing: space15,
          children: [
            AppFormWidget(
              hint: Strings.searchEmpName,
              value: stateTimeSheet.empNameFilter,
              onChanged: (val) => cubit.updateData(empNameFilter: val),
            ),
            // Row(
            //   spacing: space15,
            //   children: [
            //     Expanded(
            //       child: AppFormWidget(
            //         hint: Strings.dateFrom,
            //         closeKeyBoard: true,
            //         value: stateTimeSheet.fromDateFilter,
            //         onTap: () {
            //           customDatePickerWidget(
            //             context,
            //             selectedDate: (v) =>
            //                 cubit.updateData(fromDateFilter: v),
            //           );
            //         },
            //       ),
            //     ),
            //     Expanded(
            //       child: AppFormWidget(
            //         hint: Strings.dateTo,
            //         closeKeyBoard: true,
            //         value: stateTimeSheet.toDateFilter,
            //         onTap: () {
            //           customDatePickerWidget(
            //             context,
            //             selectedDate: (v) => cubit.updateData(toDateFilter: v),
            //           );
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              spacing: space15,
              children: [
                Expanded(
                  child: CustomButton(
                    text: Strings.reset,
                    buttonColor: AppColors.orange,
                    ontap: () => cubit.updateData(resetFilterList: true),
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    text: Strings.search,
                    ontap: () => cubit.filterActivity(),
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
