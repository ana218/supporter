import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/nav_bar/bottom_navigation_bar_cubit.dart';
import '../../../cubit/nav_bar/bottom_navigation_bar_states.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';

class CustomBottomNavBarWidget extends StatefulWidget {
  const CustomBottomNavBarWidget({
    super.key,
    required this.currentIndex,
    this.anotherScreen = false,
    this.usedBgColor = false,
    required this.onTap,
  });

  final int currentIndex;
  final bool? anotherScreen;
  final bool usedBgColor;
  final Function(int)? onTap;

  @override
  State<CustomBottomNavBarWidget> createState() =>
      _CustomBottomNavBarWidgetState();
}

class _CustomBottomNavBarWidgetState extends State<CustomBottomNavBarWidget> {
  @override
  void initState() {
    // hideOnlyNavigationBar();
    // TODO: implement initState
    super.initState();
  }

  void hideOnlyNavigationBar() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [SystemUiOverlay.top], // إبقاء الشريط العلوي فقط
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomNavBarCubit, BottomNavBarStates>(
      builder: (context, state) {
        var cubit = BottomNavBarCubit.get(context);
        return BottomNavigationBar(
          backgroundColor: AppColors.white,
          selectedItemColor: AppColors.app,
          unselectedItemColor: AppColors.grey,
          type: Theme.of(context).bottomNavigationBarTheme.type,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: AppText.bodyM,
          unselectedLabelStyle: AppText.bodyS,
          currentIndex: widget.currentIndex,
          items: cubit.bottomItem,
          onTap: widget.onTap,
        );
        // return CustomContainerWidget(
        //   padding: 0,
        //   color: AppColors.black.withOpacity(.7),
        //   child: BottomBarFloating(
        //     items: cubit.bottomItem,
        //     titleStyle: AppText.bodyS,
        //     blur: .9,
        //     color: AppColors.black,
        //     colorSelected: AppColors.app,
        //     backgroundColor: AppColors.white,
        //     curve: Curves.decelerate,
        //     indexSelected: widget.currentIndex,
        //     paddingVertical: space10,
        //     duration: const Duration(seconds: 10),
        //     onTap: widget.onTap,
        //   ),
        // );
      },
    );
  }
}
