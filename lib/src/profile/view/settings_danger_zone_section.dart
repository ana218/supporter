import 'package:flutter/material.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsDangerZoneSection extends StatelessWidget {
  const SettingsDangerZoneSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Strings.dangerZoneTitle.toUpperCase(),
          style: AppText.greyM.copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        CustomContainerWidget(
          child: SettingsItemWidget(
            icon: Icons.delete,
            iconColor: AppColors.grey,
            title: Strings.deleteAccount,
            titleColor: AppColors.red,
            isLast: true,
          ),
        ),
      ],
    );
  }
}
