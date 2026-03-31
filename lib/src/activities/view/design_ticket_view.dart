import 'package:flutter/material.dart';

import '../../../models/activities/design/design_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/row_with_expand_value_widget.dart';

class DesignTicketView extends StatelessWidget {
  const DesignTicketView({super.key, this.item});
  final ActivityDesignModel? item;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PubTextStyle(
          '${Strings.designTicke} - ${item?.designId}',
          style: AppText.bodyL,
        ),
        CustomContainerWidget(
          child: Column(
            spacing: space10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowWithExpandValueWidget(
                title: Strings.name,
                value: item?.designName,
              ),
              RowWithExpandValueWidget(
                title: Strings.type,
                value: item?.designTypeName,
              ),
              RowWithExpandValueWidget(
                title: Strings.component,
                value: item?.componentName,
              ),
              RowWithExpandValueWidget(title: Strings.requirement, value: ''),
              RowWithExpandValueWidget(
                title: Strings.skill,
                value: item?.skillName,
              ),
              Column(
                spacing: space5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PubTextStyle(Strings.description, style: AppText.labelS),
                  PubTextStyle(item?.designDetails, isHTML: true),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
