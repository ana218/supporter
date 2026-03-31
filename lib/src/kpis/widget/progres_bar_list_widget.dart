import 'package:flutter/material.dart';

import '../../../models/publice_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';

class ProgresBarListWidget extends StatelessWidget {
  const ProgresBarListWidget({super.key, required this.chartList});
  final List<ChartData> chartList;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PubTextStyle(Strings.completionStatusByProject, style: AppText.bodyL),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Row(
            children: chartList
                .map(
                  (e) => Expanded(
                    flex: e.value?.toInt() ?? 1,
                    child: CustomContainerWidget(
                      width: 10,
                      height: 10,
                      color: e.color,
                      borderRadius: 0,
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: space15,
          runSpacing: space15,
          children: chartList
              .map(
                (e) => Row(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomContainerWidget(
                      width: 10,
                      height: 10,
                      color: e.color,
                    ),
                    PubTextStyle(e.label, style: AppText.labelS),
                  ],
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
