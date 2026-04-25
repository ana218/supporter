import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_state.dart';
import '../../../../public/theme/theme.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/custom_button.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import 'widget/auth_form_widget.dart';
import 'widget/create_account_widget.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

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
                spacing: space20,
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AuthFormWidget(
                    attachImage: true,
                    userName: true,
                    phone: true,
                    confirmPass: true,
                  ),
                  CustomButton(
                    condation: authState.loginLoading,
                    text: Strings.logIn,
                    ontap: () => authCubit.login(context),
                  ),
                  SizedBox(height: space10),
                  CreateAccountWidget(isLogin: false),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
