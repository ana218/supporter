import 'package:flutter/material.dart';

import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_app_bar.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../nav_bar/custom_scaffold_widget.dart';
import 'view/alert_section.dart';
import 'view/guide_section.dart';
import 'view/header_section.dart';
import 'view/info_section.dart';

class DocDetailsPage extends StatelessWidget {
  const DocDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: "Document Details"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          spacing: space15,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AlertSection(),
            HeaderSection(),
            InfoSection(),
            GuideSection(),
            Row(
              spacing: space15,
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'view scan',
                    hasBorder: true,
                    buttonColor: AppColors.white,
                    ontap: () {},
                  ),
                ),
                Expanded(
                  child: CustomButton(
                    text: Strings.delete,
                    buttonColor: AppColors.red,
                    ontap: () {},
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
