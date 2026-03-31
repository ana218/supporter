import 'package:flutter/material.dart';

import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../widget/pie_chart_widget.dart';
import '../widget/statistce_card_widget.dart';

class MeetingDeliverablesView extends StatelessWidget {
  const MeetingDeliverablesView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Column(
        spacing: space15,
        children: [
          Row(
            children: [
              PubTextStyle('Meeting Deliverables', style: AppText.bodyL),
            ],
          ),
          Center(child: PieChartWidget(title: 'On-Time')),
          PubTextStyle('Deliverable Completion', style: AppText.bodyL),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Row(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomContainerWidget(
                      width: 10,
                      height: 10,
                      color: AppColors.green,
                    ),
                    PubTextStyle('On-Time', style: AppText.labelS),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Row(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomContainerWidget(
                      width: 10,
                      height: 10,
                      color: AppColors.orange,
                    ),
                    PubTextStyle('Delayed', style: AppText.labelS),
                  ],
                ),
              ),
            ],
          ),
          StatistceCardWidget(
            title: 'Meeting Attendance',
            value: '100%',
            valueColor: AppColors.green,
          ),
        ],
      ),
    );
  }
}
