import 'package:flutter/material.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';
import '../widgets/info_row_widget.dart';

class InfoSection extends StatelessWidget {
  const InfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoRowWidget(
            title: Strings.docNumberTitle,
            value: Strings.docNumberValue,
          ),
          InfoRowWidget(
            title: Strings.issuingCountryTitle,
            value: Strings.issuingCountryValue,
          ),
          InfoRowWidget(
            title: Strings.issuingAuthorityTitle,
            value: Strings.issuingAuthorityValue,
          ),
          InfoRowWidget(
            title: Strings.issueDateTitle,
            value: Strings.issueDateValue,
          ),
          InfoRowWidget(
            title: Strings.expiryDateTitle,
            value: Strings.expiryDateValue,
          ),
          InfoRowWidget(
            title: Strings.renewalCostTitle,
            value: Strings.renewalCostValue,
          ),
          InfoRowWidget(title: Strings.tagsTitle, value: Strings.tagsValue),
        ],
      ),
    );
  }
}
