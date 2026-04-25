import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

import '../../../public/routes/routes.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/navigation.dart';

class CreateAccountWidget extends StatelessWidget {
  const CreateAccountWidget({super.key, this.isLogin = true});
  final bool isLogin;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: space10,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          !isLogin ? Strings.haveAccount : Strings.newAccount,
          style: AppText.greyS,
        ),
        InkWell(
          onTap: () {
            Navigation.pushNamed(
              context,
              !isLogin ? AppRoutes.login : AppRoutes.register,
              type: PageTransitionType.sharedAxisScale,
            );
          },
          child: Text(
            !isLogin ? Strings.logIn : Strings.createAccount,
            style: AppText.titleL,
          ),
        ),
      ],
    );
  }
}
