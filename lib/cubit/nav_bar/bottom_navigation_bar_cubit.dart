import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../public/shared/strings.dart';
import '../../src/home/home_page.dart';
import 'bottom_navigation_bar_states.dart';

class BottomNavBarCubit extends Cubit<BottomNavBarStates> {
  BottomNavBarCubit() : super(BottomNavBarInitialStates());

  static BottomNavBarCubit get(context) => BlocProvider.of(context);

  int curentIndex = 0;

  List<String> get title => [
    Strings.activities,
    Strings.reviewMeeting,
    Strings.kpis,
    Strings.timeSheet,
    Strings.profile,
  ];

  List<BottomNavigationBarItem> get bottomItem => [
    BottomNavigationBarItem(
      icon: const Icon(Icons.local_activity_outlined),
      label: Strings.activities,
    ),
    BottomNavigationBarItem(
      icon: const Icon(Icons.rate_review_outlined),
      label: Strings.reviewMeeting,
    ),
    BottomNavigationBarItem(
      icon: const Icon(Icons.bar_chart_rounded),
      label: Strings.kpis,
    ),
    BottomNavigationBarItem(
      icon: const Icon(Icons.schedule_outlined),
      label: Strings.timeSheet,
    ),
    BottomNavigationBarItem(
      icon: const Icon(Icons.person_2_outlined),
      label: Strings.profile,
    ),
  ];

  List<Widget> get screens => const [
    HomePage(),
    HomePage(),
    HomePage(),
    HomePage(),
    HomePage(),
  ];

  void changeBottomNavBar(int index) {
    curentIndex = index;
    emit(PageBottomNavStates(index: index));
  }
}
