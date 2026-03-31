import 'package:flutter/material.dart';

import '../../../../public/theme/app_text.dart';
import '../../../../public/widgets/const/custom_image_widget.dart';
import '../../../public/theme/theme.dart';

class OnboardingWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Spacer to push content down slightly to balance the layout
        const Spacer(flex: 2),
        // Flexible/Expanded to ensure responsiveness on smaller devices
        Flexible(
          flex: 4,
          child: CustomImageWidget(
            borderRadius: space15,
            image: imagePath,
            height: 140, // Adjust size based on exported assets
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 48),
        Text(
          title,
          style: AppText.titleL, // Ensure titleL exists in AppText
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Text(
            description,
            style: AppText.bodyM, // Ensure bodyM exists in AppText
            textAlign: TextAlign.center,
          ),
        ),
        // Spacer to push content up and balance layout
        const Spacer(flex: 3),
      ],
    );
  }
}
