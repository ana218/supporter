import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../cubit/auth/auth_cubit.dart';
import '../../../cubit/auth/auth_state.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/form/switch_button_widget.dart';
import '../../drawer/widget/settings_item_widget.dart';

class SettingsAccountSection extends StatelessWidget {
  const SettingsAccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        final authCubit = context.read<AuthCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.accountTitle.toUpperCase(),
              style: AppText.greyM.copyWith(letterSpacing: 1.2),
            ),
            const SizedBox(height: 12),
            Column(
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
                  title: Strings.themeMode,
                  icon: Icons.dark_mode_outlined,
                  widget: CustomSwitch(
                    initValue: Strings.darkMode,
                    onChanged: (bool val) {
                      Strings.setDarkMode = val;
                      authCubit.themeMode(Strings.setDarkMode);
                      print('AuthCubit.darkMode == ${Strings.darkMode}');
                    },
                  ),
                ),
                SettingsItemWidget(
                  icon: Icons.notifications,
                  iconColor: AppColors.amberAccent,
                  title: Strings.notification,
                ),
                SettingsItemWidget(
                  icon: Icons.language,
                  iconColor: AppColors.app,
                  title: Strings.language,
                  isLast: true,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
