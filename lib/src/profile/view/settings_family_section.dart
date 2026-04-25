import 'package:flutter/material.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsFamilySection extends StatelessWidget {
  const SettingsFamilySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Strings.familyTitle.toUpperCase()',
          style: AppText.greyM.copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        CustomContainerWidget(
          child: Column(
            children: [
              SettingsItemWidget(
                icon: Icons.bar_chart,
                iconColor: AppColors.green,
                title: 'Strings.analyticsReports',
                // ontap: () => Navigator.pushNamed(context, AppRoutes.analytics),
              ),
              SettingsItemWidget(
                icon: Icons.notifications,
                iconColor: AppColors.amberAccent,
                title: Strings.notification,
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
