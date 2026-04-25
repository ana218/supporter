import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_state.dart';
import '../../../../public/theme/theme.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../public/shared/images.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_text.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/const/custom_image_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'widget/auth_form_widget.dart';
import 'widget/create_account_widget.dart';
import 'widget/remember_forgot_widgte.dart';
import 'widget/socile_widget.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, authState) {
        final authCubit = context.read<AuthCubit>();
        return CustomScaffoldWidget(
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(space20),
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
                    Strings.appName,
                    style: AppText.bodyB.copyWith(fontSize: 22),
                  ),
                  AuthFormWidget(logo: false),
                  RememberForgotWidgte(),
                  CustomButton(
                    condation: authState.loginLoading,
                    text: Strings.logIn,
                    ontap: () => authCubit.login(context),
                  ),
                  SizedBox(height: space5),
                  SocileWidget(),
                  SizedBox(height: space5),
                  CreateAccountWidget(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
