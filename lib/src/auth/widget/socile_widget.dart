import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/auth/auth_cubit.dart';
import '../../../cubit/auth/auth_state.dart';
import '../../../public/shared/images.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_image_widget.dart';
import '../../../public/widgets/const/custom_null_widget_api.dart';

class SocileWidget extends StatelessWidget {
  const SocileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, authState) {
        // final authCubit = context.read<AuthCubit>();
        return Column(
          spacing: space20,
          children: [
            Row(
              spacing: space15,
              children: [
                Expanded(child: Divider(color: AppColors.grey)),
                Text(Strings.or, style: AppText.greyS),
                Expanded(child: Divider(color: AppColors.grey)),
              ],
            ),
            CustomNullWidgetAPI(
              condition: true,
              isLoading: authState.loginLoading,
              child: Row(
                spacing: space20,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomImageWidget(
                    width: 40,
                    height: 40,
                    // borderRadius: 10,
                    // padding: 5,
                    // boxShadow: true,
                    // color: AppColors.whiteColor,
                    assetImage: Images.apple,
                    // onTap: () => authCubit.login(context),
                  ),
                  CustomImageWidget(
                    width: 40,
                    height: 40,
                    // borderRadius: 10,
                    // padding: 5,
                    // boxShadow: true,
                    // color: AppColors.whiteColor,
                    assetImage: Images.google,
                    // onTap: () => authCubit.login(context),
                  ),
                  CustomImageWidget(
                    width: 40,
                    height: 40,
                    // borderRadius: 10,
                    // padding: 5,
                    // boxShadow: true,
                    // color: AppColors.whiteColor,
                    assetImage: Images.facebook,
                    // onTap: () => authCubit.login(context),
                  ),
                  CustomImageWidget(
                    width: 40,
                    height: 40,
                    // borderRadius: 10,
                    // padding: 5,
                    // boxShadow: true,
                    // color: AppColors.whiteColor,
                    assetImage: Images.instagram,
                    // onTap: () => authCubit.login(context),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
