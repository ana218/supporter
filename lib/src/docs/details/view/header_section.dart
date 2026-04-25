import 'package:flutter/material.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      color: AppColors.red.withOpacity(0.09),
      hasBorder: true,
      borderColor: AppColors.red.withOpacity(0.5),
      child: Column(
        children: [
          CustomContainerWidget(
            color: AppColors.blue,
            child: Icon(Icons.flight, color: AppColors.whiteColor, size: 40),
          ),
          const SizedBox(height: 16),
          CustomContainerWidget(
            paddingType: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            color: Colors.orange.withOpacity(0.15),
            borderRadius: 20,
            child: Text(
              Strings.expiringSoon,
              style: const TextStyle(
                color: Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            Strings.docTitlePlaceholder,
            style: AppText.bodyM.copyWith(fontSize: 20),
          ),
          Text(Strings.docSubtitlePlaceholder, style: AppText.greyM),
        ],
      ),
    );
  }
}
