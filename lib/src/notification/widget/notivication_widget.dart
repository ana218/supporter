import 'package:flutter/material.dart';

import '../../../public/shared/publice_fun.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';

class NotivicationWidget extends StatelessWidget {
  const NotivicationWidget({super.key});
  // final NotificationsModel? item;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Row(
        spacing: space10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomContainerWidget(
            width: space10,
            height: space10,
            boxShadow: false,
            color: PubFun.getRandomColor(),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('title', style: AppText.bodyL),
              Text(
                '',
                // DateTimeFormat.formatDate('item?.createdAt'),
                style: AppText.labelS,
              ),
              SizedBox(height: space5),
              Text('item?.desc', style: AppText.bodyM),
            ],
          ),
        ],
      ),
    );
  }
}
