import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/activity/activity_cubit.dart';
import '../../cubit/activity/activity_state.dart';
import '../../models/publice_model.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/form/custom_date_picker_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import '../widget/app_form_widget.dart';
import 'widget/select_team_members_widget.dart';

class AddActivityScreen extends StatelessWidget {
  const AddActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActivityCubit, ActivityState>(
      listener: (context, state) {},
      builder: (context, stateActivity) {
        final cubit = context.read<ActivityCubit>();
        return CustomScaffoldWidget(
          appBar: CustomAppBar(title: Strings.addActivity),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(space15),
                    child: Column(
                      spacing: space15,
                      children: [
                        AppFormWidget(
                          text: Strings.type,
                          hint: Strings.type,
                          items: activityTypeList.map((e) => e?.title).toList(),
                          newValue: (val) {
                            final item = activityTypeList.firstWhere(
                              (e) => e?.title == val,
                            );
                            cubit.updateData(taskType: item);
                          },
                        ),
                        AppFormWidget(
                          text: Strings.subject,
                          hint: Strings.enterTaskSubject,
                          value: stateActivity.subject,
                          onChanged: (val) => cubit.updateData(subject: val),
                        ),
                        Row(
                          spacing: space15,
                          children: [
                            Expanded(
                              child: AppFormWidget(
                                text: Strings.dueDate,
                                hint: Strings.dueDate,
                                closeKeyBoard: true,
                                value: stateActivity.dueDate,
                                onTap: () {
                                  customDatePickerWidget(
                                    context,
                                    selectedDate: (v) {
                                      cubit.updateData(dueDate: v);
                                    },
                                  );
                                },
                              ),
                            ),
                            Expanded(
                              child: AppFormWidget(
                                text: Strings.effortDay,
                                hint: Strings.day,
                                keyboardType: TextInputType.number,
                                value: stateActivity.expectedEffortDays
                                    ?.toString(),
                                onChanged: (val) => cubit.updateData(
                                  expectedEffortDays: double.tryParse(val),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SelectTeamMembersWidget(),
                        AppFormWidget(
                          text: Strings.notes,
                          hint: Strings.notes,
                          value: stateActivity.notes,
                          minLines: 1,
                          maxLines: 5,
                          onChanged: (val) => cubit.updateData(notes: val),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              CustomButton(
                margin: space15,
                text: Strings.save,
                condation: stateActivity.addActivityLoading,
                ontap: () => cubit.addActivity(context),
              ),
            ],
          ),
        );
      },
    );
  }
}
