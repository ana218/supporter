import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/auth/auth_cubit.dart';
import '../../../cubit/auth/auth_state.dart';
import '../../../public/routes/routes.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../../public/shared/publice_fun.dart';
import '../../../public/widgets/form/custom_check_box_button_widget.dart';

class RememberForgotWidgte extends StatelessWidget {
  const RememberForgotWidgte({
    super.key,
    this.rememberMe = true,
    this.forgotPass = true,
  });
  final bool rememberMe;
  final bool forgotPass;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, authState) {
        final authCubit = context.read<AuthCubit>();
        return Row(
          mainAxisSize: rememberMe && forgotPass
              ? MainAxisSize.max
              : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (rememberMe)
              CustomCheckboxButtonWidget(
                title: Strings.rememberMe,
                value: authState.saveUser ?? false,
                onTap: (val) {
                  authCubit.updateData(saveUser: val ?? false);
                  PubFun.rememberMe(
                    saveUser: val ?? false, //authState.saveUser,
                    email: authState.email,
                    password: authState.password,
                  );
                },
              ),
            if (forgotPass)
              InkWell(
                child: Text(Strings.forgotPass, style: AppText.bodyM),
                onTap: () => Navigation.push(context, AppRoutes.forgetPass),
              ),
          ],
        );
      },
    );
  }
}
