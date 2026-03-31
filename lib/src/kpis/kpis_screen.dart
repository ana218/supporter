import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../cubit/kpis/kpis_cubit.dart';
import '../../cubit/kpis/kpis_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_null_widget_api.dart';
import 'view/activity_performance_view.dart';
import 'view/time_sheet_view.dart';

class KpisScreen extends StatefulWidget {
  const KpisScreen({super.key});

  @override
  State<KpisScreen> createState() => _KpisScreenState();
}

class _KpisScreenState extends State<KpisScreen> {
  @override
  void initState() {
    final cubit = context.read<KpisCubit>();
    cubit.onRefresh();

    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) {
        return BlocBuilder<KpisCubit, KpisState>(
          builder: (context, stateKpis) {
            return RefreshIndicator(
              color: AppColors.app,
              onRefresh: () async => context.read<KpisCubit>().onRefresh(),
              child: CustomNullWidgetAPI(
                condition: true,
                isLoading:
                    stateKpis.activityKpiLoading ||
                    stateKpis.meetingKpiLoading ||
                    stateKpis.timeSheetKpiLoading,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(space20),
                    child: Column(
                      spacing: space20,
                      children: [
                        if (stateKpis.activityKpis != null)
                          ActivityPerformanceView(
                            title: Strings.activityPerformance,
                            item: stateKpis.activityKpis,
                          ),
                        if (stateKpis.timeSheetKpis != null)
                          TimeSheetView(item: stateKpis.timeSheetKpis),
                        if (stateKpis.meetingKpis != null)
                          ActivityPerformanceView(
                            title: Strings.meetingDeliverables,
                            item: stateKpis.meetingKpis,
                          ),

                        // MeetingDeliverablesView(),
                        SizedBox(height: space10),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
