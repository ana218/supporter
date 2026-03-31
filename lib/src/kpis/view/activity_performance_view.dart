import 'package:flutter/material.dart';

import '../../../models/kpis/activity meeting kpi/activity_meeting_kpi_model.dart';
import '../../../models/publice_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../widget/pie_chart_widget.dart';
import '../widget/progres_bar_list_widget.dart';
import '../widget/statistce_card_widget.dart';

class ActivityPerformanceView extends StatelessWidget {
  const ActivityPerformanceView({super.key, this.title, this.item});
  final String? title;
  final ActivityMeetingKpiModel? item;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Column(
        spacing: space15,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PubTextStyle(title, style: AppText.bodyL),
          Center(
            child: PieChartWidget(title: Strings.completion, item: item),
          ),
          Row(
            spacing: space15,
            children: [
              Expanded(
                child: StatistceCardWidget(
                  title: Strings.total,
                  value: item?.totalActivities.toString(),
                  valueColor: AppColors.orange,
                ),
              ),
              Expanded(
                child: StatistceCardWidget(
                  title: Strings.completedOnTime,
                  value: item?.completedOnTime.toString(),
                  valueColor: AppColors.blue,
                ),
              ),
              Expanded(
                child: StatistceCardWidget(
                  title: Strings.completedLate,
                  value: item?.completedLate.toString(),
                  valueColor: AppColors.pink,
                ),
              ),
            ],
          ),
          ProgresBarListWidget(
            chartList: [
              ChartData(
                Strings.completion,
                item?.completionPercentage,
                AppColors.green,
              ),
              ChartData(
                Strings.inProgress,
                item?.inProgressPercentage,
                AppColors.blue,
              ),
              ChartData(
                Strings.delayed,
                item?.delayPercentage,
                AppColors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
