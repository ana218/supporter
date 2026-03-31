import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_tab_bar_widget.dart';
import 'view/manager_time_sheet_list_view.dart';
import 'view/time_sheet_List_view.dart';

class TimeSheetScreen extends StatelessWidget {
  const TimeSheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) {
        return Strings.userModel?.isManager != "Y"
            ? TimeSheetListView()
            : CustomTabBarWidget(
                margin: EdgeInsets.all(space15),
                fullWeight: true,
                length: 2,
                tabs: [Strings.timeSheet, Strings.managerComments],
                children: [TimeSheetListView(), ManagerTimeSheetListView()],
              );
      },
    );
  }
}
