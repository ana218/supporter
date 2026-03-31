import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/meeting/meeting_cubit.dart';
import '../../../cubit/meeting/meeting_state.dart';
import '../../../models/meeting/attendance users/attendance_users_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/bottom_sheet_widget.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../../../public/widgets/form/custom_check_box_button_widget.dart';
import '../../widget/icon_action_widget.dart';
import '../../widget/pub_text_style.dart';

class MeetingAttendEmpWidget extends StatelessWidget {
  const MeetingAttendEmpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            PubTextStyle(Strings.attend),
            CustomButton(
              width: 150,
              height: 40,
              icon: Icon(Icons.add, color: AppColors.whiteColor),
              text: Strings.addAttend,
              ontap: () => bottomSheetWidget(
                context,
                Strings.attend,
                (_) => BlocBuilder<MeetingCubit, MeetingState>(
                  builder: (context, stateMeeting) {
                    final cubit = context.read<MeetingCubit>();
                    return PublicListView<AttenUsersModel>(
                      condition: stateMeeting.attenUsersList.isNotEmpty,
                      isLoading: stateMeeting.attenUsersLoading,
                      padding: space15,
                      initFunction: () => cubit.getAttenUsers(),
                      items: stateMeeting.attenUsersList,
                      itemBuilder: (BuildContext context, item, int index) {
                        return CustomContainerWidget(
                          child: CustomCheckboxButtonWidget(
                            value: item?.isSelect ?? false,
                            onTap: (val) =>
                                cubit.selectUser(val ?? false, item),
                            subTitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                PubTextStyle(item?.fullName),
                                if (item?.notes != null)
                                  PubTextStyle(
                                    item?.notes,
                                    style: AppText.labelS,
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        BlocBuilder<MeetingCubit, MeetingState>(
          builder: (context, stateMeeting) {
            return PublicListView<AttenUsersModel>(
              condition: stateMeeting.attenUsersSelect.isNotEmpty,
              isLoading: stateMeeting.attenUsersLoading,
              shrinkWrap: true,
              primary: false,
              padding: 0,
              items: stateMeeting.attenUsersSelect,
              itemBuilder: (BuildContext context, item, int index) {
                return CustomContainerWidget(
                  child: Row(
                    spacing: space10,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            PubTextStyle(item?.fullName ?? item?.userName),
                            if (item?.notes != null)
                              PubTextStyle(item?.notes, style: AppText.labelS),
                          ],
                        ),
                      ),
                      IconActionWidget(
                        icon: Icons.remove_circle_outline,
                        color: AppColors.red,
                        onTap: () =>
                            context.read<MeetingCubit>().removeSelectUser(item),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
