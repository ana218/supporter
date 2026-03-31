import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../cubit/time sheet/time_sheet_state.dart';
import '../../../models/time sheet/manager time sheet/manager_time_sheet_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_expand_widget.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../../widget/pub_text_style.dart';
import '../widget/manager_filter_widget.dart';
import '../widget/manager_time_sheet_widget.dart';

class ManagerTimeSheetListView extends StatelessWidget {
  const ManagerTimeSheetListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomExpandWidget(
          margin: space15,
          main: PubTextStyle('${Strings.filter} / ${Strings.search}'),
          onExpande: ManagerFilterWidget(),
        ),

        // Padding(
        //   padding: const EdgeInsets.symmetric(horizontal: space15),
        //   child: Row(
        //     spacing: space15,
        //     children: [
        //       Expanded(
        //         child: CustomButton(
        //           text: Strings.approve,
        //           buttonColor: AppColors.green,
        //           ontap: () {},
        //         ),
        //       ),
        //       Expanded(
        //         child: CustomButton(
        //           text: Strings.returnSheet,
        //           buttonColor: AppColors.pink,
        //           ontap: () {},
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
        Expanded(
          child: BlocBuilder<TimeSheetCubit, TimeSheetState>(
            builder: (context, stateTimeSheet) =>
                PublicListView<ManagerTimeSheetModel>(
                  condition:
                      stateTimeSheet.timeSheetFilterList?.isNotEmpty ??
                      stateTimeSheet.managerTimeSheetList.isNotEmpty,
                  isLoading: stateTimeSheet.managerTimeSheetLoading,
                  items:
                      stateTimeSheet.timeSheetFilterList ??
                      stateTimeSheet.managerTimeSheetList,
                  initFunction: () =>
                      context.read<TimeSheetCubit>().getManagerTimeSheet(),
                  onRefresh: () =>
                      context.read<TimeSheetCubit>().getManagerTimeSheet(),
                  itemBuilder: (BuildContext context, item, int index) {
                    return ManagerTimeSheetWidget(item: item);
                  },
                ),
          ),
        ),
        SizedBox(height: space20),
      ],
    );
  }
}
