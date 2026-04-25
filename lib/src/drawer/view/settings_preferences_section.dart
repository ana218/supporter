import 'package:flutter/material.dart';

import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/form/switch_button_widget.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsPreferencesSection extends StatelessWidget {
  const SettingsPreferencesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Strings.preferences,
          style: AppText.greyM.copyWith(letterSpacing: 1.2),
        ),
        const SizedBox(height: 12),
        CustomContainerWidget(
          child: Column(
            children: [
              SettingsItemWidget(
                title: Strings.themeMode,
                icon: Icons.dark_mode,
                iconColor: AppColors.indigoAccent,
                widget: CustomSwitch(
                  initValue: Strings.darkMode,
                  // value: Strings.darkMode,
                  onChanged: (bool val) {
                    Strings.setDarkMode = val;
                    // navBarCubit.themeMode(Strings.setDarkMode);
                    print('AuthCubit.darkMode == ${Strings.darkMode}');
                  },
                ),
              ),

              SettingsItemWidget(
                title: Strings.notification,
                icon: Icons.notifications_active,
                iconColor: AppColors.amberAccent,
                isLast: true,
                widget: CustomSwitch(
                  initValue: Strings.darkMode,
                  // value: Strings.darkMode,
                  onChanged: (bool val) {
                    Strings.setDarkMode = val;
                    // navBarCubit.themeMode(Strings.setDarkMode);
                    print('AuthCubit.darkMode == ${Strings.darkMode}');
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
