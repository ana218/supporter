import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_button.dart';
import '../widget/app_form_widget.dart';
import '../widget/pub_text_style.dart';
import 'view/assigned_project_view.dart';
import 'view/skills_competencies_view.dart';
import 'view/user_data_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (BuildContext context, AuthState state) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsGeometry.all(space15),
            child: Column(
              spacing: space15,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserDataView(),
                SkillsCompetenciesView(),
                AssignedProjectView(),
                PubTextStyle(Strings.changePassword, style: AppText.bodyL),
                AppFormWidget(
                  controller: TextEditingController(),
                  hint: Strings.password,
                ),
                AppFormWidget(
                  controller: TextEditingController(),
                  hint: Strings.newPassword,
                ),
                CustomButton(text: Strings.save, ontap: () {}),
                CustomButton(
                  text: Strings.logout,
                  hasBorder: true,
                  buttonColor: Colors.transparent,
                  styleTextButton: AppText.redM,
                  borderColor: AppColors.red,
                  ontap: () {},
                ),
                SizedBox(height: space15),
              ],
            ),
          ),
        );
      },
    );
  }
}
