import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/public/public_cubit.dart';
import '../../../cubit/public/public_state.dart';
import '../../../models/public/assignee/assignee_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../../../public/widgets/form/custom_check_box_button_widget.dart';
import '../../widget/pub_text_style.dart';

class SelectTeamMembersWidget extends StatelessWidget {
  const SelectTeamMembersWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PublicCubit, PublicState>(
      listener: (context, state) {},
      builder: (context, statePublic) {
        final cubit = context.read<PublicCubit>();
        return Column(
          spacing: space10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PubTextStyle(Strings.assignee),
            CustomContainerWidget(
              child: Column(
                spacing: space15,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomCheckboxButtonWidget(
                    onTap: (newValue) => cubit.selectAll(newValue ?? false),
                    value:
                        statePublic.assigneeList.isNotEmpty &&
                        statePublic.assigneeList.every(
                          (e) => e?.isSelect ?? false,
                        ),
                    title: Strings.selectAll,
                  ),
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.grey1.withOpacity(.3),
                  ),
                  PublicListView<AssigneeModel>(
                    initFunction: () => cubit.getAssignee(),
                    condition: statePublic.assigneeList.isNotEmpty,
                    isLoading: statePublic.assigneeLoading,
                    shrinkWrap: true,
                    primary: true,
                    height: 200,
                    padding: 0,
                    items: statePublic.assigneeList,
                    itemBuilder: (context, item, index) {
                      return CustomCheckboxButtonWidget(
                        onTap: (newValue) =>
                            cubit.selectUser(newValue ?? false, item),
                        value: item?.isSelect ?? false,
                        subTitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            PubTextStyle(item?.fullName),
                            PubTextStyle(item?.userName, style: AppText.labelS),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
