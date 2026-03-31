import 'package:flutter/material.dart';

import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/custom_image_widget.dart';
import '../../widget/pub_text_style.dart';

class UserDataView extends StatelessWidget {
  const UserDataView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space15,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              CustomImageWidget(width: 100, height: 100, borderRadius: 100),
              PubTextStyle(
                '${Strings.userModel?.fname} ${Strings.userModel?.lname}',
                style: AppText.bodyL,
              ),
              PubTextStyle(Strings.userModel?.title, style: AppText.labelM),
            ],
          ),
        ),
        PubTextStyle(Strings.contactInfo, style: AppText.bodyL),
        CustomContainerWidget(
          child: Column(
            spacing: space20,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Row(
                      spacing: space10,
                      children: [
                        Icon(
                          Icons.email_outlined,
                          size: 20,
                          color: AppColors.grey,
                        ),
                        PubTextStyle(Strings.email, style: AppText.labelM),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: PubTextStyle(
                      Strings.userModel?.email,
                      style: AppText.bodyM,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: Row(
                      spacing: space10,
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          size: 20,
                          color: AppColors.grey,
                        ),
                        PubTextStyle(Strings.phone, style: AppText.labelM),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: PubTextStyle('', style: AppText.bodyM),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
