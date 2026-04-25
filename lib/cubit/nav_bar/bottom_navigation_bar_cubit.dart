import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../public/shared/images.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../src/activity/activity_page.dart';
import '../../src/docs/docs_page.dart';
import '../../src/financial/financial_page.dart';
import '../../src/news/news_page.dart';
import '../../src/vibes/vibes_page.dart';
import 'bottom_navigation_bar_states.dart';

class BottomNavBarCubit extends Cubit<BottomNavBarStates> {
  BottomNavBarCubit() : super(BottomNavBarInitialStates());

  static BottomNavBarCubit get(context) => BlocProvider.of(context);

  int curentIndex = 0;

  List<String> get title => [
    Strings.activity,
    Strings.financial,
    Strings.vibes,
    Strings.news,
    Strings.docs,
  ];

  List<BottomNavigationBarItem> get bottomItem => [
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        Images.home,
        width: 24,
        height: 24,
        color: curentIndex == 0 ? AppColors.app : AppColors.grey,
      ),
      label: Strings.activity,
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        Images.money,
        width: 24,
        height: 24,
        color: curentIndex == 1 ? AppColors.app : AppColors.grey,
      ),
      label: Strings.financial,
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        Images.events,
        width: 24,
        height: 24,
        color: curentIndex == 2 ? AppColors.app : AppColors.grey,
      ),
      label: Strings.vibes,
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        Images.news,
        width: 24,
        height: 24,
        color: curentIndex == 3 ? AppColors.app : AppColors.grey,
      ),
      label: Strings.news,
    ),
    BottomNavigationBarItem(
      icon: SvgPicture.asset(
        Images.files,
        width: 24,
        height: 24,
        color: curentIndex == 4 ? AppColors.app : AppColors.grey,
      ),
      label: Strings.docs,
    ),
  ];

  List<Widget> get screens => const [
    ActivityPage(),
    FinancialPage(),
    VibesPage(),
    NewsPage(),
    DocsPage(),
  ];

  void changeBottomNavBar(int index) {
    curentIndex = index;
    emit(PageBottomNavStates(index: index));
  }
}
