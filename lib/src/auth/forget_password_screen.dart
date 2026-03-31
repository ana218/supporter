import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/theme.dart';
import '../../public/shared/images.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/const/custom_image_widget.dart';
import '../../public/widgets/form/custom_text_form_field.dart';
import '../nav_bar/custom_scaffold_widget.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, authState) {
        // final authCubit = context.read<AuthCubit>();

        return CustomScaffoldWidget(
          appBar: CustomAppBar(title: "Forgot Password".tr()),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(space20),
              child: Column(
                children: [
                  CustomImageWidget(
                    assetImage: Images.passwordImage,
                    fit: BoxFit.scaleDown,
                    width: 150,
                    height: 150,
                  ),
                  const SizedBox(height: space20),
                  CustomTextFormField(
                    controller: userNameController,
                    labelText: "User Name".tr(),
                    hasBorder: true,
                    iconPrefix: Icon(
                      Icons.person_3_outlined,
                      color: AppColors.app,
                    ),
                  ),
                  const SizedBox(height: space20),
                  CustomTextFormField(
                    controller: emailController,
                    labelText: "Email".tr(),
                    hasBorder: true,
                    iconPrefix: Icon(
                      Icons.person_3_outlined,
                      color: AppColors.app,
                    ),
                  ),
                  const SizedBox(height: space20),
                  CustomButton(
                    // condation: authState.forgotPassLoading,
                    text: "ارسال".tr(),
                    ontap: () async {
                      // await authCubit.forgotPassword(
                      //   context,
                      //   userName: userNameController.text,
                      //   email: emailController.text,
                      // );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
