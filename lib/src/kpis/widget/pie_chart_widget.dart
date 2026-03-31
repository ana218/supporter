import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../models/kpis/activity meeting kpi/activity_meeting_kpi_model.dart';
import '../../../models/publice_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../widget/pub_text_style.dart';

class PieChartWidget extends StatelessWidget {
  const PieChartWidget({super.key, this.title, this.item});
  final String? title;
  final ActivityMeetingKpiModel? item;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 170,
      child: SfCircularChart(
        annotations: <CircularChartAnnotation>[
          CircularChartAnnotation(
            widget: Column(
              spacing: space10,
              mainAxisSize: MainAxisSize.min,
              children: [
                PubTextStyle(
                  '${item?.completionPercentage}%',
                  style: AppText.bodyL.copyWith(fontSize: 32),
                ),
                if (title != null) PubTextStyle(title, style: AppText.labelM),
              ],
            ),
          ),
        ],
        series: <CircularSeries>[
          DoughnutSeries<ChartData, String>(
            dataSource: [
              ChartData(
                Strings.completed,
                item?.completionPercentage,
                AppColors.green,
              ),
              ChartData(
                Strings.remaining,
                item?.inProgressPercentage,
                AppColors.grey,
              ),
            ],
            xValueMapper: (data, _) => data.label,
            yValueMapper: (data, _) => data.value,
            pointColorMapper: (data, _) => data.color,
            innerRadius: '85%',
            radius: '100%',
          ),
        ],
      ),
    );
  }
}
