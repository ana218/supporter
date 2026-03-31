import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../models/time sheet/manager time sheet/manager_time_sheet_model.dart';
import '../../../public/routes/routes.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../widget/icon_action_widget.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/status_widget.dart';

class ManagerTimeSheetWidget extends StatelessWidget {
  const ManagerTimeSheetWidget({super.key, this.item});
  final ManagerTimeSheetModel? item;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Row(
        children: [
          Expanded(
            child: Column(
              spacing: space5,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PubTextStyle(item?.fullName, style: AppText.bodyL),
                PubTextStyle(
                  '${item?.weekFrom} - ${item?.weekTo}',
                  style: AppText.labelM,
                ),
                StatusWidget(status: item?.status),
              ],
            ),
            //    CustomCheckboxButtonWidget(
            //   value: false,
            //   subTitle: Column(
            //     spacing: space5,
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       PubTextStyle(item?.fullName, style: AppText.bodyL),
            //       PubTextStyle(
            //         '${item?.weekFrom} - ${item?.weekTo}',
            //         style: AppText.labelM,
            //       ),
            //       StatusWidget(status: item?.status),
            //     ],
            //   ),
            // ),
          ),
          Row(
            spacing: space5,
            children: [
              CustomContainerWidget(
                width: 30,
                height: 30,
                padding: 0,
                borderRadius: 100,
                alignment: Alignment.center,
                child: PubTextStyle(
                  item?.submissionCount.toString(),
                  style: AppText.bodyM,
                ),
              ),
              IconActionWidget(
                icon: Icons.visibility_outlined,
                color: AppColors.grey1,
                onTap: () {
                  context.read<TimeSheetCubit>().updateData(
                    managerTimeSheetSelect: item,
                  );
                  Navigation.push(
                    context,
                    AppRoutes.teamTimeSheetDetailsScreen,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
