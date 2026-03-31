import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/activity/activity_cubit.dart';
import '../../../cubit/activity/activity_state.dart';
import '../../../models/activities/qc ticket/qc_ticket_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/row_with_expand_value_widget.dart';
import '../widget/status_drop_down_list_widget.dart';

class QcTicketView extends StatelessWidget {
  const QcTicketView({super.key, this.item});
  final QcTicketModel? item;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PubTextStyle('QC - ${item?.qcTicketId}', style: AppText.bodyL),
        Row(
          spacing: space15,
          children: [
            Expanded(flex: 4, child: StatusDropDownListWidget()),
            Expanded(
              child: CustomButton(
                text: Strings.save,
                condation: context.read<ActivityCubit>().state.updateQcLoading,
                ontap: () => context.read<ActivityCubit>().updateQcStatus(),
              ),
            ),
          ],
        ),
        CustomContainerWidget(
          child: Column(
            spacing: space10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowWithExpandValueWidget(
                title: Strings.title,
                value: item?.ticketTitle,
              ),
              RowWithExpandValueWidget(
                title: Strings.component,
                value: item?.componentName,
              ),
              RowWithExpandValueWidget(
                title: Strings.severity,
                value: item?.severity,
              ),
              RowWithExpandValueWidget(
                title: Strings.type,
                value: item?.ticketType,
              ),
              RowWithExpandValueWidget(
                title: Strings.requirement,
                value: item?.requirementName,
              ),
              RowWithExpandValueWidget(
                title: Strings.priority,
                value: item?.priority,
              ),
              RowWithExpandValueWidget(
                title: Strings.project,
                value: item?.projectName,
              ),
              RowWithExpandValueWidget(
                title: Strings.skill,
                value: item?.skillName,
              ),
              RowWithExpandValueWidget(
                title: Strings.status,
                value: item?.statusName,
              ),
              RowWithExpandValueWidget(
                title: Strings.submissionDate,
                value: item?.submissionDate,
              ),
              RowWithExpandValueWidget(
                title: Strings.creator,
                value: item?.createdBy,
              ),
              RowWithExpandValueWidget(
                title: Strings.assignee,
                value: item?.assignee.toString(),
              ),
              Column(
                spacing: space5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PubTextStyle(Strings.description, style: AppText.labelS),
                  if (item?.description?.isNotEmpty ?? true)
                    PubTextStyle(item?.description, isHTML: true),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
