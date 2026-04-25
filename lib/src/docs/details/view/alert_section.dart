import 'package:flutter/material.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';

class AlertSection extends StatelessWidget {
  const AlertSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      color: AppColors.red.withOpacity(0.15),
      hasBorder: true,
      borderColor: AppColors.red.withOpacity(0.6),
      borderRadius: 12,
      padding: 16,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("🚨", style: TextStyle(fontSize: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              Strings.docAlertMessage,
              style: AppText.bodyM.copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
