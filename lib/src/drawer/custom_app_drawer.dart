import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/form/switch_button_widget.dart';
import 'widget/settings_item_widget.dart';

class CustomAppDrawer extends StatefulWidget {
  const CustomAppDrawer({super.key});

  @override
  State<CustomAppDrawer> createState() => _CustomAppDrawerState();
}

class _CustomAppDrawerState extends State<CustomAppDrawer> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (BuildContext context, AuthState state) {},
      builder: (context, authState) {
        final authCubit = context.read<AuthCubit>();
        return Drawer(
          backgroundColor: AppColors.white,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: space15),
              child: Column(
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
                  //           Strings.userModel?.username?[0] ?? '',
                  //           style: AppText.bodyM,
                  //         ),
                  //       ),
                  //       Text(
                  //         Strings.userModel?.username ?? '',
                  //         style: AppText.bodyL,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  const SizedBox(height: space20),

                  // SettingsItemWidget(
                  //   icon: Icons.person_2_outlined,
                  //   title: Strings.profile,
                  //   ontap: () =>
                  //       Navigation.push(context, AppRoutes.profileScreen),
                  // ),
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
                  // SettingsItemWidget(
                  //   title: "Change Password",
                  //   icon: Icons.lock_open_outlined,
                  //   ontap: () =>
                  //       Navigation.push(context, AppRoutes.changePass),
                  // ),
                  SettingsItemWidget(
                    title: "LogOut",
                    icon: Icons.logout,
                    isLast: true,
                    ontap: () => authCubit.logout(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
