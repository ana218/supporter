import 'package:flutter/material.dart';

import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';

class ActivityWidget extends StatelessWidget {
  const ActivityWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      padding: 0,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.bg,
          child: Icon(Icons.notifications_outlined, color: AppColors.app),
        ),
        title: Text('title', style: AppText.bodyM),
        subtitle: Text('subtitle', style: AppText.greyS),
        trailing: Text('trailing', style: AppText.greyS),
      ),
    );
  }
}
