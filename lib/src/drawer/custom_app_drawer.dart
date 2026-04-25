import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../profile/view/settings_about_section.dart';
import '../profile/view/settings_account_section.dart';
import '../profile/view/settings_danger_zone_section.dart';
import '../profile/view/settings_preferences_section.dart';
import '../profile/view/settings_security_section.dart';

class CustomAppDrawer extends StatefulWidget {
  const CustomAppDrawer({super.key});

  @override
  State<CustomAppDrawer> createState() => _CustomAppDrawerState();
}

class _CustomAppDrawerState extends State<CustomAppDrawer> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        // final authCubit = context.read<AuthCubit>();
        return Drawer(
          backgroundColor: AppColors.white,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: space15),
                child: Column(
                  spacing: space15,
                  children: [
                    // CustomContainerWidget(
                    //   // onTap: () =>
                    //   //     Navigation.push(context, AppRoutes.profileScreen),
                    //   child: Row(
                    //     spacing: space15,
                    //     children: [
                    //       CircleAvatar(
                    //         backgroundColor: AppColors.bg,
                    //         child: Text(
                    //           Strings.userModel?.fname?[0] ?? '',
                    //           style: AppText.bodyM,
                    //         ),
                    //       ),
                    //       Text(
                    //         Strings.userModel?.fname ?? '',
                    //         style: AppText.bodyL,
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    // const SizedBox(height: space20),
                    SettingsAccountSection(),
                    SettingsPreferencesSection(),
                    SettingsSecuritySection(),
                    SettingsAboutSection(),
                    SettingsDangerZoneSection(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
