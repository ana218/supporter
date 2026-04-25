import 'package:flutter/material.dart';

import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_container_widget.dart';
import '../drawer/widget/settings_item_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'view/settings_account_section.dart';
import 'view/settings_danger_zone_section.dart';
import 'view/settings_family_section.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: space15, vertical: space20),
        child: Column(
          spacing: 24,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomContainerWidget(
              child: SettingsItemWidget(
                icon: Icons.person,
                iconColor: AppColors.grey,
                title: Strings.profile,
                isLast: true,
                // ontap: () => Navigation.push(context, AppRoutes.profile),
              ),
            ),
            SettingsAccountSection(),
            SettingsFamilySection(),
            SettingsDangerZoneSection(),
            SizedBox(height: space20),
          ],
        ),
      ),
    );
  }
}
