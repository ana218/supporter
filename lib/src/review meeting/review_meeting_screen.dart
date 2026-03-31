import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../cubit/meeting/meeting_cubit.dart';
import '../../cubit/meeting/meeting_state.dart';
import '../../models/meeting/review meeting/review_meeting_model.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_expand_widget.dart';
import '../../public/widgets/const/navigation.dart';
import '../../public/widgets/const/publice_list_view.dart';
import '../widget/pub_text_style.dart';
import 'widget/meeting_filter_widget.dart';
import 'widget/review_meeting_widget.dart';

class ReviewMeetingScreen extends StatelessWidget {
  const ReviewMeetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) {
        return Stack(
          children: [
            Column(
              children: [
                CustomExpandWidget(
                  margin: space15,
                  main: PubTextStyle('${Strings.filter} / ${Strings.search}'),
                  onExpande: MeetingFilterWidget(),
                ),
                Expanded(
                  child: BlocBuilder<MeetingCubit, MeetingState>(
                    builder: (context, stateMeeting) {
                      final cubit = context.read<MeetingCubit>();
                      return PublicListView<ReviewMeetingModel>(
                        condition:
                            stateMeeting.reviewMeetingFilterList?.isNotEmpty ??
                            stateMeeting.reviewMeetingList.isNotEmpty,
                        isLoading:
                            stateMeeting.reviewMeetingLoading ||
                            stateMeeting.deleteMeetingLoading,
                        initFunction: () => cubit.getReviewMeeting(),
                        onRefresh: () => cubit.getReviewMeeting(),
                        items:
                            stateMeeting.reviewMeetingFilterList ??
                            stateMeeting.reviewMeetingList,
                        itemBuilder: (BuildContext context, item, int index) {
                          return ReviewMeetingWidget(item: item);
                        },
                      );
                    },
                  ),
                ),
                SizedBox(height: space20),
              ],
            ),
            Positioned(
              right: space10,
              bottom: 40,
              child: FloatingActionButton(
                backgroundColor: AppColors.app,
                child: Icon(Icons.add, color: AppColors.whiteColor),
                onPressed: () =>
                    Navigation.push(context, AppRoutes.addMeetingScreen),
              ),
            ),
          ],
        );
      },
    );
  }
}
