import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../cubit/nav_bar/bottom_navigation_bar_cubit.dart';
import '../../cubit/nav_bar/bottom_navigation_bar_states.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../drawer/custom_app_drawer.dart';
import 'custom_scaffold_widget.dart';
import 'widget/custom_bottom_nav_bar_widget.dart';

class NavBarScreen extends StatelessWidget {
  const NavBarScreen({super.key, this.userSelectedIndex});
  final int? userSelectedIndex;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (BuildContext context, AuthState state) {},
      builder: (context, authState) {
        return BlocBuilder<BottomNavBarCubit, BottomNavBarStates>(
          builder: (context, state) {
            var cubit = BottomNavBarCubit.get(context);
            return CustomScaffoldWidget(
              appBar: CustomAppBar(
                title: cubit.title[userSelectedIndex ?? cubit.curentIndex],
              ),
              body: cubit.screens[userSelectedIndex ?? cubit.curentIndex],
              bottomNavigationBar: CustomBottomNavBarWidget(
                currentIndex: userSelectedIndex ?? cubit.curentIndex,
                usedBgColor: true,
                onTap: (index) {
                  cubit.changeBottomNavBar(userSelectedIndex ?? index);
                },
              ),
              drawer: const CustomAppDrawer(),
            );
          },
        );
      },
    );
  }
}
