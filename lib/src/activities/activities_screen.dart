import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/activity/activity_cubit.dart';
import '../../cubit/activity/activity_state.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../models/activities/activity/activity_model.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_expand_widget.dart';
import '../../public/widgets/const/navigation.dart';
import '../../public/widgets/const/publice_list_view.dart';
import '../widget/pub_text_style.dart';
import 'widget/activities_widget.dart';
import 'widget/activity_filter_widget.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) {
        return Stack(
          alignment: AlignmentGeometry.bottomRight,
          children: [
            Column(
              children: [
                CustomExpandWidget(
                  margin: space15,
                  main: PubTextStyle('${Strings.filter} / ${Strings.search}'),
                  onExpande: ActivityFilterWidget(),
                ),
                Expanded(
                  child: BlocBuilder<ActivityCubit, ActivityState>(
                    builder: (context, stateActivity) =>
                        PublicListView<ActivityModel>(
                          condition:
                              stateActivity.filterActivity?.isNotEmpty ??
                              stateActivity.listActivity.isNotEmpty,
                          isLoading: stateActivity.activityLoading,
                          initFunction: () =>
                              context.read<ActivityCubit>().getActivityList(),
                          onRefresh: () =>
                              context.read<ActivityCubit>().getActivityList(),
                          items:
                              stateActivity.filterActivity ??
                              stateActivity.listActivity,
                          itemBuilder: (BuildContext context, item, int index) {
                            return ActivitiesWidget(item: item);
                          },
                        ),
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
                    Navigation.push(context, AppRoutes.addActivityScreen),
              ),
            ),
          ],
        );
      },
    );
  }
}
