import 'package:flutter/material.dart';

import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsAboutSection extends StatelessWidget {
  const SettingsAboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(Strings.about, style: AppText.greyM.copyWith(letterSpacing: 1.2)),
        const SizedBox(height: 12),
        CustomContainerWidget(
          child: Column(
            children: [
              SettingsItemWidget(
                icon: Icons.info,
                iconColor: AppColors.app,
                title: Strings.appVersion,
                subtitle: "v1.0.0",
                // ontap: () => Navigation.push(context, AppRoutes.profile),
              ),
              SettingsItemWidget(
                icon: Icons.description,
                iconColor: AppColors.grey,
                title: Strings.terms,
                isLast: true,
                // ontap: () => Navigation.push(context, AppRoutes.profile),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
