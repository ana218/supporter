import 'package:flutter/material.dart';

import '../../../public/helpers/init_getit.dart';
import '../../../public/routes/routes.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsSecuritySection extends StatelessWidget {
  const SettingsSecuritySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Strings.security,
          style: AppText.greyM.copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        CustomContainerWidget(
          child: Column(
            children: [
              SettingsItemWidget(
                icon: Icons.lock,
                iconColor: AppColors.orange,
                title: Strings.changePassword,
                ontap: () => Navigation.push(context, AppRoutes.changePass),
              ),
              SettingsItemWidget(
                icon: Icons.logout,
                iconColor: AppColors.red,
                title: Strings.logout,

                isLast: true,
                ontap: () async {
                  Navigation.pushNamed(context, AppRoutes.login);
                  sharedPref.removeUserData();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
