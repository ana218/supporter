import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/meeting/meeting_cubit.dart';
import '../../../cubit/meeting/meeting_state.dart';
import '../../../models/publice_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../widget/app_form_widget.dart';

class MeetingFilterWidget extends StatelessWidget {
  const MeetingFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MeetingCubit, MeetingState>(
      listener: (BuildContext context, MeetingState state) {},
      builder: (context, stateMeeting) {
        final cubit = context.read<MeetingCubit>();
        return Column(
          spacing: space15,
          children: [
            AppFormWidget(
              // text: Strings.name,
              hint: Strings.name,
              value: stateMeeting.meetingName,
              onChanged: (val) => cubit.updateData(meetingName: val),
            ),
            Row(
              spacing: space15,
              children: [
                Expanded(
                  child: AppFormWidget(
                    // text: Strings.initiative,
                    hint: Strings.initiative,
                    value: stateMeeting.initiativesSelect?.initiativeName,
                    closeKeyBoard: true,
                    onTap: () => cubit.getInitiativesByUser(),
                    items: stateMeeting.initiativesList
                        .map((e) => e?.initiativeName)
                        .toList(),
                    newValue: (val) => cubit.selectInitiatives(val),
                  ),
                ),
                Expanded(
                  child: AppFormWidget(
                    // text: Strings.project,
                    hint: Strings.project,
                    value: stateMeeting.projectSelect?.projectName,
                    closeKeyBoard: true,
                    items: stateMeeting.projectList
                        .map((e) => e?.projectName)
                        .toList(),
                    newValue: (val) {
                      final item = stateMeeting.projectList.firstWhere(
                        (e) => e?.projectName == val,
                      );
                      cubit.updateData(projectSelect: item);
                    },
                  ),
                ),
              ],
            ),

            AppFormWidget(
              // text: Strings.status,
              hint: Strings.status,
              value: stateMeeting.localStatusSelect?.title,
              items: localStatusList.map((e) => e?.title).toList(),
              newValue: (val) {
                final item = localStatusList.firstWhere((e) => e?.title == val);
                cubit.updateData(localStatusSelect: item);
              },
            ),

            // Row(
            //   spacing: space15,
            //   children: [
            //     Expanded(
            //       child: AppFormWidget(
            //         text: 'from Date',
            //         hint: 'from',
            //         closeKeyBoard: true,
            //         iconSuffix: Icon(
            //           Icons.date_range_rounded,
            //           color: AppColors.app,
            //         ),
            //         onTap: () {
            //           customDatePickerWidget(
            //             context,
            //             selectedDate: (newDate) {},
            //           );
            //         },
            //       ),
            //     ),
            //     Expanded(
            //       child: AppFormWidget(
            //         text: 'to Date',
            //         hint: 'to',
            //         closeKeyBoard: true,
            //         iconSuffix: Icon(
            //           Icons.date_range_rounded,
            //           color: AppColors.app,
            //         ),
            //         onTap: () {
            //           customDatePickerWidget(
            //             context,
            //             selectedDate: (newDate) {},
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
                    ontap: () => context.read<MeetingCubit>().updateData(
                      resetReviewMeetingFilterList: true,
                    ),
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    text: Strings.search,
                    ontap: () => context.read<MeetingCubit>().filterActivity(),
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
