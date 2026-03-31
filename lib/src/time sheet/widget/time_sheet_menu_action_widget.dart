import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/time sheet/time_sheet_cubit.dart';
import '../../../cubit/time sheet/time_sheet_state.dart';
import '../../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/pop_up_message.dart';
import '../../../public/widgets/const/popup_menu_widget.dart';
import '../../widget/app_form_widget.dart';
import '../../widget/icon_action_widget.dart';

class TimeSheetMenuActionWidget extends StatelessWidget {
  const TimeSheetMenuActionWidget({
    super.key,
    this.item,
    required this.myTimesheet,
  });
  final bool myTimesheet;
  final TimeSheetModel? item;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimeSheetCubit, TimeSheetState>(
      builder: (context, stateTimeSheet) {
        final cubit = context.read<TimeSheetCubit>();
        return DropMenuWidget<Widget>(
          newValue: (index, p1) {
            if (myTimesheet) {
              if (index == 0) {
                cubit.editTimeSheet(context, item);
              }
              if (index == 1) {
                cubit.deleteTimeSheet(item);
              }
              if (index == 2 && item?.status != 'S') {
                cubit.submitTimeSheet(context, timesheet: item);
              }
            } else {
              if (index == 0) {
                cubit.managerUpdate(context, 'A');
              }
              if (index == 1) {
                cubit.managerUpdate(context, 'R');
              }
              if (index == 2) {
                popUpMessage(
                  context,
                  title: Strings.edit,
                  submitText: Strings.approve,
                  onSubmit: () => cubit.managerUpdate(context, 'A'),
                  cancelText: Strings.returnSheet,
                  onCancel: () => cubit.managerUpdate(context, 'R'),
                  content: Column(
                    spacing: space15,
                    children: [
                      AppFormWidget(
                        hint: Strings.hours,
                        keyboardType: TextInputType.number,
                        value: item?.managerInputHours.toString().trim(),
                        onChanged: (val) => cubit.updateData(
                          managerhuors: double.tryParse(val),
                        ),
                      ),
                      AppFormWidget(
                        hint: Strings.managerComments,
                        value: item?.managerComments.toString().trim(),
                        minLines: 1,
                        maxLines: 5,
                        onChanged: (val) =>
                            cubit.updateData(managerComment: val),
                      ),
                    ],
                  ),
                );
              }
            }
          },
          itemList: [
            if (myTimesheet) ...[
              IconActionWidget(
                text: Strings.edit,
                icon: Icons.edit_calendar_outlined,
              ),
              IconActionWidget(
                text: Strings.delete,
                icon: Icons.delete_outline_rounded,
                color: AppColors.red,
              ),
              if (item?.status != 'S')
                IconActionWidget(
                  text: Strings.submit,
                  icon: Icons.send_rounded,
                  color: AppColors.greenAccent,
                ),
            ],

            if (!myTimesheet) ...[
              IconActionWidget(
                text: Strings.approve,
                icon: Icons.check_circle_outline_rounded,
                color: AppColors.greenAccent,
              ),
              IconActionWidget(
                text: Strings.returnSheet,
                icon: Icons.repeat_rounded,
                color: AppColors.orange,
              ),
              IconActionWidget(
                text: Strings.edit,
                icon: Icons.edit_calendar_outlined,
              ),
            ],
          ],
        );
      },
    );
  }
}
