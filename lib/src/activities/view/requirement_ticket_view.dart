import 'package:flutter/material.dart';

import '../../../models/activities/requirement/requirement_ticket_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../widget/pub_text_style.dart';
import '../../widget/row_with_expand_value_widget.dart';

class RequirementTicketView extends StatelessWidget {
  const RequirementTicketView({super.key, this.item});
  final RequirementTicketModel? item;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PubTextStyle(
          '${Strings.requirements} - ${item?.requirementId}',
          style: AppText.bodyL,
        ),
        CustomContainerWidget(
          child: Column(
            spacing: space10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RowWithExpandValueWidget(
                title: Strings.name,
                value: item?.requirementName,
              ),
              RowWithExpandValueWidget(
                title: Strings.relatedRequirements,
                value: item?.relatedRequirements,
              ),
              // RowWithExpandValueWidget(title: Strings.rEQREF, value: 'REQ.REF'),
              RowWithExpandValueWidget(
                title: Strings.skill,
                value: item?.skillName,
              ),
              RowWithExpandValueWidget(
                title: Strings.component,
                value: item?.componentName,
              ),
              Column(
                spacing: space5,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PubTextStyle(Strings.description, style: AppText.labelS),
                  if (item?.requirementDetails?.isNotEmpty ?? false)
                    PubTextStyle(item?.requirementDetails, isHTML: true),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
