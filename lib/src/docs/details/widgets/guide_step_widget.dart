import 'package:flutter/material.dart';

import '../../../../public/theme/app_text.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';

class GuideStepWidget extends StatelessWidget {
  const GuideStepWidget({
    super.key,
    required this.stepNumber,
    required this.instruction,
  });

  final int stepNumber;
  final String instruction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomContainerWidget(
            width: 24,
            height: 24,
            color: Colors.blueAccent,
            padding: 0,
            alignment: Alignment.center,
            child: Center(
              child: Text(
                stepNumber.toString(),
                style: AppText.bodyM.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              instruction,
              style: AppText.bodyM.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
