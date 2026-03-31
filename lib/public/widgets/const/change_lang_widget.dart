import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../routes/routes.dart';
import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';
import 'navigation.dart';

class ChangeLangWidget extends StatelessWidget {
  const ChangeLangWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: space15,
      children: [
        CustomContainerWidget(
          width: 100,
          padding: space10,
          color: AppColors.app,
          alignment: Alignment.center,
          child: Column(
            spacing: space5,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon(Icons.language_rounded, color: AppColors.white),
              Text(Strings.arabic, style: AppText.whiteL),
            ],
          ),
          onTap: () async {
            Strings.setLang = Strings.ar;
            await context.setLocale(Locale(Strings.ar));
            Navigation.pushNamed(context, AppRoutes.navBar);
          },
        ),
        CustomContainerWidget(
          width: 100,
          padding: space10,
          color: AppColors.app,
          alignment: Alignment.center,
          child: Column(
            spacing: space5,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon(Icons.language_rounded, color: AppColors.white),
              Text(Strings.english, style: AppText.whiteM),
            ],
          ),
          onTap: () async {
            Strings.setLang = Strings.en;
            await context.setLocale(Locale(Strings.en));
            Navigation.pushNamed(context, AppRoutes.navBar);
          },
        ),
      ],
    );
  }
}
