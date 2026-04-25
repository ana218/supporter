import 'package:flutter/material.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsAccountSection extends StatelessWidget {
  const SettingsAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Strings.accountTitle.toUpperCase(),
          style: AppText.greyM.copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        CustomContainerWidget(
          child: Column(
            children: [
              SettingsItemWidget(
                icon: Icons.person,
                iconColor: AppColors.grey,
                title: Strings.profileSettings,
              ),
              SettingsItemWidget(
                icon: Icons.lock,
                iconColor: AppColors.orange,
                title: Strings.securityBiometrics,
              ),
              SettingsItemWidget(
                icon: Icons.language,
                iconColor: AppColors.app,
                title: Strings.language,
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
