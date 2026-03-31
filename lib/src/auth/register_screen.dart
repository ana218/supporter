import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_state.dart';
import '../../../../public/theme/theme.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../public/shared/images.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/const/custom_image_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'widget/auth_form_widget.dart';
import 'widget/remember_forgot_widgte.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, authState) {
        final authCubit = context.read<AuthCubit>();
        return CustomScaffoldWidget(
          body: Padding(
            padding: const EdgeInsets.all(space15),
            child: SingleChildScrollView(
              child: Column(
                spacing: space15,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomImageWidget(
                    width: 100,
                    height: 100,
                    assetImage: Images.logo,
                  ),
                  Text(
                    Strings.tdp,
                    style: AppText.bodyB.copyWith(fontSize: 22),
                  ),
                  AuthFormWidget(logo: false),
                  CustomButton(
                    condation: authState.loginLoading,
                    text: Strings.logIn,
                    ontap: () => authCubit.login(context),
                  ),
                  SizedBox(height: space5),
                  Row(
                    spacing: space15,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomButton(
                        width: 100,
                        height: 40,
                        borderRadius: 100,
                        text: Strings.english,
                        hasBorder: true,
                        buttonColor: Strings.currentLocale == Strings.en
                            ? AppColors.app.withOpacity(0.15)
                            : AppColors.white.withOpacity(0.15),
                        styleTextButton: Strings.currentLocale == Strings.en
                            ? AppText.titleM
                            : AppText.bodyM,
                        ontap: () {},
                      ),
                      CustomButton(
                        width: 100,
                        height: 40,
                        borderRadius: 100,
                        text: Strings.arabic,
                        hasBorder: true,
                        buttonColor: Strings.currentLocale != Strings.en
                            ? AppColors.app.withOpacity(0.15)
                            : AppColors.white.withOpacity(0.15),
                        styleTextButton: Strings.currentLocale != Strings.en
                            ? AppText.titleM
                            : AppText.bodyM,
                        ontap: () => authCubit.login(context),
                      ),
                    ],
                  ),
                  RememberForgotWidgte(rememberMe: false),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
