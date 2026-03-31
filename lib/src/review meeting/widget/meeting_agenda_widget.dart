import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/meeting/meeting_cubit.dart';
import '../../../cubit/meeting/meeting_state.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../../widget/app_form_widget.dart';
import '../../widget/icon_action_widget.dart';
import '../../widget/pub_text_style.dart';

class MeetingAgendaWidget extends StatelessWidget {
  const MeetingAgendaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MeetingCubit, MeetingState>(
      builder: (context, stateMeeting) {
        final cubit = context.read<MeetingCubit>();
        return Column(
          spacing: space10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: space10,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  flex: 4,
                  child: AppFormWidget(
                    text: Strings.agenda,
                    hint: Strings.agenda,
                    value: stateMeeting.agenda,
                    onChanged: (val) => cubit.updateData(agenda: val),
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    icon: Icon(Icons.send, color: AppColors.whiteColor),
                    ontap: () => cubit.addAgendaList(),
                  ),
                ),
              ],
            ),
            PublicListView<String>(
              condition: stateMeeting.agendaList.isNotEmpty,
              isLoading: stateMeeting.agendaLoading,
              shrinkWrap: true,
              primary: false,
              padding: 0,
              items: stateMeeting.agendaList,
              itemBuilder: (BuildContext context, item, int index) {
                return CustomContainerWidget(
                  child: Row(
                    spacing: space10,
                    children: [
                      Expanded(child: PubTextStyle('${index + 1}. $item')),
                      IconActionWidget(
                        onTap: () => cubit.removeAgendaListItem(item),
                        icon: Icons.remove_circle_outline,
                        color: AppColors.red,
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
