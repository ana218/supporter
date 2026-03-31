import 'package:flutter/material.dart';

import '../../../models/kpis/time sheet kpi/time_sheet_kpi_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../widget/statistce_card_widget.dart';

class TimeSheetView extends StatelessWidget {
  const TimeSheetView({super.key, this.item});
  final TimeSheetKpiModel? item;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Column(
        spacing: space15,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PubTextStyle(Strings.timeSheetCompliance, style: AppText.bodyL),
          Row(
            spacing: space15,
            children: [
              Expanded(
                child: StatistceCardWidget(
                  title: Strings.submissionRate,
                  value: item?.submissionHours.toString(),
                  valueColor: AppColors.orange,
                ),
              ),
              Expanded(
                child: StatistceCardWidget(
                  title: Strings.avgHoursLogged,
                  value: item?.approvedHours.toString(),
                  valueColor: AppColors.green,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PubTextStyle(Strings.varianceFromStandard, style: AppText.bodyM),
              PubTextStyle(
                '${item?.varianceHours} hrs',
                style: AppText.orangeM,
              ),
            ],
          ),
          LinearProgressIndicator(
            value: (item?.submissionHours ?? 0) > 0
                ? ((item?.approvedHours ?? 0) / (item?.submissionHours ?? 1))
                      .clamp(0.0, 1.0)
                : 0,
            minHeight: 6,
            borderRadius: BorderRadius.circular(100),
            backgroundColor: AppColors.grey,
            valueColor: AlwaysStoppedAnimation(AppColors.orange),
          ),
        ],
      ),
    );
  }
}
