import 'package:flutter/material.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/widgets/const/custom_button.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';
import '../widgets/guide_step_widget.dart';

class GuideSection extends StatelessWidget {
  const GuideSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Strings.renewalGuideTitle,
            style: AppText.greyS.copyWith(letterSpacing: 1.2),
          ),
          const SizedBox(height: 16),
          GuideStepWidget(stepNumber: 1, instruction: Strings.guideStep1),
          GuideStepWidget(stepNumber: 2, instruction: Strings.guideStep2),
          GuideStepWidget(stepNumber: 3, instruction: Strings.guideStep3),
          GuideStepWidget(stepNumber: 4, instruction: Strings.guideStep4),
          GuideStepWidget(stepNumber: 5, instruction: Strings.guideStep5),
          const SizedBox(height: 24),
          CustomButton(
            ontap: () {},
            hasBorder: true,
            buttonColor: AppColors.white,
            icon: const Icon(
              Icons.language,
              color: Colors.blueAccent,
              size: 20,
            ),
            text: Strings.openOfficialPortal,
          ),
        ],
      ),
    );
  }
}
