import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/profile/profile_cubit.dart';
import '../../../cubit/profile/profile_state.dart';
import '../../../models/profile/projects/projects_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/status_widget.dart';

class AssignedProjectView extends StatelessWidget {
  const AssignedProjectView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (BuildContext context, ProfileState state) {},
      builder: (context, stateProfile) {
        final cubit = context.read<ProfileCubit>();
        return Column(
          spacing: space15,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PubTextStyle(Strings.assignedProject, style: AppText.bodyL),
            PublicListView<ProjectsModel>(
              initFunction: () => cubit.getProjects(),
              condition: stateProfile.projectsList.isNotEmpty,
              isLoading: stateProfile.projectsLoading,
              shrinkWrap: true,
              primary: false,
              padding: 0,
              items: stateProfile.projectsList,
              itemBuilder: (context, item, index) {
                return CustomContainerWidget(
                  alignment: Alignment.center,
                  child: Row(
                    spacing: space5,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      PubTextStyle(item?.subject),
                      StatusWidget(status: item?.status),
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
