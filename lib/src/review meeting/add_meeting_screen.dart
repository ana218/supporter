import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../cubit/meeting/meeting_cubit.dart';
import '../../cubit/meeting/meeting_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/const/custom_container_widget.dart';
import '../../public/widgets/form/custom_date_picker_widget.dart';
import '../../public/widgets/form/switch_button_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import '../widget/app_form_widget.dart';
import '../widget/pub_text_style.dart';
import 'widget/meeting_agenda_widget.dart';
import 'widget/meeting_attend_emp_widget.dart';

class AddMeetingScreen extends StatelessWidget {
  const AddMeetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<MeetingCubit, MeetingState>(
      listener: (BuildContext context, MeetingState state) {},
      builder: (context, stateMeeting) {
        final cubit = context.read<MeetingCubit>();
        return CustomScaffoldWidget(
          appBar: CustomAppBar(title: Strings.addMeeting),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsetsGeometry.all(space15),
                    child: Column(
                      spacing: space15,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomContainerWidget(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                spacing: space10,
                                children: [
                                  Icon(Icons.check_circle_outline_outlined),
                                  PubTextStyle(Strings.meetinDone),
                                ],
                              ),
                              CustomSwitch(
                                initValue: stateMeeting.meetingStatus == 1,
                                onChanged: (bool val) => cubit.updateData(
                                  meetingStatus: val ? 1 : 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        CustomContainerWidget(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                spacing: space10,
                                children: [
                                  Icon(Icons.highlight_off_rounded),
                                  PubTextStyle(Strings.meetinCancle),
                                ],
                              ),
                              CustomSwitch(
                                initValue: stateMeeting.meetingStatus == 0,
                                onChanged: (bool val) => cubit.updateData(
                                  meetingStatus: val ? 0 : 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        AppFormWidget(
                          text: Strings.meetinName,
                          hint: Strings.meetinName,
                          value: stateMeeting.meetingName,
                          onChanged: (val) =>
                              cubit.updateData(meetingName: val),
                        ),
                        AppFormWidget(
                          text: Strings.initiative,
                          hint: Strings.initiative,
                          value: stateMeeting.initiativesSelect?.initiativeName,
                          closeKeyBoard: true,
                          onTap: () => cubit.getInitiativesByUser(),
                          items: stateMeeting.initiativesList
                              .map((e) => e?.initiativeName)
                              .toList(),
                          newValue: (val) {
                            cubit.selectInitiatives(val);
                          },
                        ),
                        AppFormWidget(
                          text: Strings.project,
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
                        AppFormWidget(
                          text: Strings.meetingDate,
                          hint: Strings.meetingDate,
                          value: stateMeeting.meetingDate,
                          closeKeyBoard: true,
                          onTap: () {
                            customDatePickerWidget(
                              context,
                              selectedDateTime: (val) {
                                cubit.updateData(
                                  meetingDate: DateFormat(
                                    "yyyy-MM-dd'T'HH:mm:ss",
                                  ).format(val),
                                );
                              },
                            );
                          },
                        ),
                        MeetingAttendEmpWidget(),
                        MeetingAgendaWidget(),
                      ],
                    ),
                  ),
                ),
              ),
              CustomButton(
                margin: space15,
                text: Strings.save,
                condation: stateMeeting.addMeetingLoading,
                ontap: () => stateMeeting.reviewMeetingSelect != null
                    ? cubit.updateMeeting(context)
                    : cubit.addMeeting(context),
              ),
            ],
          ),
        );
      },
    );
  }
}
