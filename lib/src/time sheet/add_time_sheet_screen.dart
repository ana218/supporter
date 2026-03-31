import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/time sheet/time_sheet_cubit.dart';
import '../../cubit/time sheet/time_sheet_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/form/custom_date_picker_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import '../widget/app_form_widget.dart';

class AddTimeSheetScreen extends StatelessWidget {
  const AddTimeSheetScreen({super.key, this.isEdit = false});
  final bool isEdit;

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: Strings.addTimeSheet),
      body: BlocBuilder<TimeSheetCubit, TimeSheetState>(
        builder: (context, stateTimeSheet) {
          final cubit = context.read<TimeSheetCubit>();
          print(
            'timeActivityName == ${stateTimeSheet.genericActiveSelect?.timeActivityName}',
          );
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(space15),
              child: Column(
                spacing: space15,
                children: [
                  AppFormWidget(
                    text: Strings.genericActivity,
                    hint: Strings.genericActivity,
                    value: stateTimeSheet.genericActiveSelect?.timeActivityName,
                    items: stateTimeSheet.genericActiveList
                        .map((e) => e?.timeActivityName)
                        .toList(),
                    newValue: (val) {
                      final genericActive = stateTimeSheet.genericActiveList
                          .firstWhere((e) => e?.timeActivityName == val);
                      cubit.updateData(
                        genericActiveSelect: genericActive,
                        resetActivitiesDetailsSelect: true,
                        activityType: 1,
                      );
                    },
                  ),
                  AppFormWidget(
                    text: Strings.activity,
                    hint: Strings.activity,
                    value: stateTimeSheet.activitiesDetailsSelect?.subject,
                    items: stateTimeSheet.activitiesDetailsList
                        .map((e) => e?.subject)
                        .toList(),
                    newValue: (val) {
                      final activities = stateTimeSheet.activitiesDetailsList
                          .firstWhere((e) => e?.subject == val);
                      cubit.updateData(
                        activitiesDetailsSelect: activities,
                        resetGenericActiveSelect: true,
                        activityType: 2,
                      );
                    },
                  ),
                  Row(
                    spacing: space15,
                    children: [
                      Expanded(
                        child: AppFormWidget(
                          text: Strings.date,
                          hint: Strings.date,
                          closeKeyBoard: true,
                          value: stateTimeSheet.dayDate,
                          onTap: () {
                            customDatePickerWidget(
                              context,
                              initialDate:
                                  DateTime.parse(
                                    stateTimeSheet
                                            .weekRangesSelect
                                            ?.weekEndDate ??
                                        '',
                                  ).isBefore(DateTime.now())
                                  ? DateTime.parse(
                                      stateTimeSheet
                                              .weekRangesSelect
                                              ?.weekStartDate ??
                                          '',
                                    )
                                  : DateTime.now(),
                              firstDate: DateTime.parse(
                                stateTimeSheet
                                        .weekRangesSelect
                                        ?.weekStartDate ??
                                    '',
                              ),
                              lastDate: DateTime.parse(
                                stateTimeSheet.weekRangesSelect?.weekEndDate ??
                                    '',
                              ),
                              selectedDate: (v) {
                                cubit.updateData(dayDate: v);
                              },
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: AppFormWidget(
                          text: Strings.hours,
                          hint: Strings.hours,
                          keyboardType: TextInputType.number,
                          value: stateTimeSheet.hours?.toString(),
                          onChanged: (val) =>
                              cubit.updateData(hours: double.tryParse(val)),
                        ),
                      ),
                    ],
                  ),
                  AppFormWidget(
                    text: Strings.comments,
                    hint: Strings.comments,
                    minLines: 1,
                    maxLines: 5,
                    value: stateTimeSheet.comment,
                    onChanged: (val) => cubit.updateData(comment: val),
                  ),

                  // CustomButton(text: Strings.submit, ontap: () {}),
                  CustomButton(
                    text: Strings.save,
                    buttonColor: AppColors.orange,
                    condation: stateTimeSheet.addTimeSheetLoading,
                    ontap: () => stateTimeSheet.timeSheetSelect != null
                        ? cubit.updateTimeSheet(context)
                        : cubit.addTimeSheet(context),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
