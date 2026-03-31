import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/activity/activity_cubit.dart';
import '../../cubit/activity/activity_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'view/activity_details_data_view.dart';
import 'view/attach_view.dart';
import 'view/comment_view.dart';
import 'view/design_ticket_view.dart';
import 'view/qc_ticket_view.dart';
import 'view/requirement_ticket_view.dart';

class ActivityDetailsScreen extends StatelessWidget {
  const ActivityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ActivityCubit, ActivityState>(
      listener: (context, state) {},
      builder: (context, stateActivity) {
        // final cubit = context.read<ActivityCubit>();
        return CustomScaffoldWidget(
          appBar: CustomAppBar(title: Strings.activityDetails),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(space15),
              child: Column(
                spacing: space20,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (stateActivity.activityType == 1)
                    ActivityDetailsDataView(
                      item: stateActivity.activitySelected,
                    ),

                  if (stateActivity.activityType == 2)
                    QcTicketView(item: stateActivity.qcTicket),

                  if (stateActivity.activityType == 3)
                    DesignTicketView(item: stateActivity.activityDesign),

                  if (stateActivity.activityType == 4)
                    RequirementTicketView(item: stateActivity.requirement),

                  if (stateActivity.activityType != 1)
                    AttachView(
                      attachList: stateActivity.activityType == 2
                          ? stateActivity.qcTicket?.attachmentDTOS
                          : stateActivity.activityType == 3
                          ? stateActivity.activityDesign?.attachmentDTOS
                          : stateActivity.activityType == 4
                          ? stateActivity.requirement?.attachmentDTOS
                          : [],
                    ),

                  if (stateActivity.activityType != 4 &&
                      stateActivity.activityType != 3)
                    CommentView(
                      comments: stateActivity.activityType == 1
                          ? stateActivity.activityComments
                          : stateActivity.activityType == 2
                          ? stateActivity.qcTicket?.commentDTOS
                          : [],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
