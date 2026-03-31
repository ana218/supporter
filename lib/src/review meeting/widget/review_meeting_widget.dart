import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/meeting/meeting_cubit.dart';
import '../../../models/meeting/review meeting/review_meeting_model.dart';
import '../../../public/routes/routes.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/status_widget.dart';
import '../../widget/text_value_widget.dart';

class ReviewMeetingWidget extends StatelessWidget {
  const ReviewMeetingWidget({super.key, this.item});
  final ReviewMeetingModel? item;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Column(
        spacing: space15,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: PubTextStyle(item?.meetingName, style: AppText.bodyL),
              ),
              Row(
                spacing: space10,
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () {
                      Navigation.push(context, AppRoutes.addMeetingScreen);
                      context.read<MeetingCubit>().updateReviwMeeting(item);
                    },
                    child: Icon(
                      Icons.edit_outlined,
                      size: 20,
                      color: AppColors.grey,
                    ),
                  ),
                  InkWell(
                    onTap: () =>
                        context.read<MeetingCubit>().deleteMeeting(item),
                    child: Icon(
                      Icons.delete_outlined,
                      size: 20,
                      color: AppColors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            spacing: space10,
            children: [
              Icon(Icons.business_outlined, size: 20, color: AppColors.grey),
              TextValueWidget(
                text: 'initative: ',
                value: item?.initiativeId.toString(),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: space10,
                children: [
                  Icon(Icons.date_range, size: 20, color: AppColors.grey),
                  TextValueWidget(text: item?.meetingDate ?? ''),
                ],
              ),
              StatusWidget(
                status: item?.meetingFlag == '0'
                    ? 'C'
                    : item?.meetingFlag == '1'
                    ? 'D'
                    : 'P',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
