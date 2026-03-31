import 'package:flutter/material.dart';

import '../../../public/routes/routes.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/navigation.dart';

class NotificationAppbarIconWidget extends StatelessWidget {
  const NotificationAppbarIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // return BlocConsumer<SettingsCubit, SettingsState>(
    //   listener: (context, state) {},
    //   builder: (context, stateSettings) {
    // final cubit = context.read<SettingsCubit>();
    return Stack(
      alignment: AlignmentDirectional.topStart,
      children: [
        InkWell(
          onTap: () => Navigation.push(context, AppRoutes.notification),
          child: Icon(Icons.notifications_none_rounded, color: AppColors.black),
        ),
        // if (stateSettings.notifications?.isNotEmpty ?? false)
        CustomContainerWidget(
          width: 7,
          height: 7,
          alignment: Alignment.center,
          color: AppColors.app,
          borderRadius: 100,
          margin: 0,
          padding: 0,
        ),
      ],
    );
    //   },
    // );
  }
}
