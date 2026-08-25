import 'package:flutter/material.dart';
import 'package:supporter/src/nav_bar/custom_scaffold_widget.dart';

import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/form/app_form_widget.dart';

class AddActivityPage extends StatelessWidget {
  const AddActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: 'Add Activity'),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(space15),
        child: Column(
          spacing: space15,
          children: [
            AppFormWidget(text: 'title', hint: 'title', onChanged: (val) {}),
            AppFormWidget(text: 'date', hint: 'date', onChanged: (val) {}),
            AppFormWidget(
              text: 'details',
              hint: 'details',
              onChanged: (val) {},
            ),
            AppFormWidget(
              text: 'Category',
              hint: 'Category',
              items: ['', '', '', ''],
              newValue: (val) {},
            ),
            CustomButton(
              icon: Icon(
                Icons.done_all_rounded,
                size: 20,
                color: AppColors.white,
              ),
              text: Strings.save,
              ontap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
