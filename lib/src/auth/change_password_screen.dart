import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/auth/auth_state.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/theme.dart';
import '../../public/shared/images.dart';
import '../../public/shared/messages.dart';
import '../../public/widgets/const/custom_app_bar.dart';
import '../../public/widgets/const/custom_button.dart';
import '../../public/widgets/const/custom_image_widget.dart';
import '../../public/widgets/form/custom_text_form_field.dart';
import '../nav_bar/custom_scaffold_widget.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  late final GlobalKey<FormState> _formKey;
  late final TextEditingController _oldPasswordController;
  late final TextEditingController _newPasswordController;

  @override
  void initState() {
    _formKey = GlobalKey<FormState>();
    _oldPasswordController = TextEditingController();
    _newPasswordController = TextEditingController();
    super.initState();
  }

  bool viewPassword = false;
  bool viewNewPassword = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, authState) {
        // final authCubit = context.read<AuthCubit>();
        return CustomScaffoldWidget(
          appBar: CustomAppBar(title: "تغيير كلمة المرور".tr()),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(space20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomImageWidget(
                      assetImage: Images.passwordImage,
                      height: 200,
                      width: 250,
                    ),
                    const SizedBox(height: space20),
                    CustomTextFormField(
                      controller: _oldPasswordController,
                      labelText: "كلمة المرور القديمة",
                      obscureText: viewPassword == false ? true : false,
                      hasBorder: true,
                      iconPrefix: Icon(
                        Icons.person_3_outlined,
                        color: AppColors.app,
                      ),
                      iconSuffix: InkWell(
                        onTap: () {
                          setState(() {
                            viewPassword = !viewPassword;
                          });
                        },
                        child: Icon(
                          viewPassword == false
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.app,
                          size: 22,
                        ),
                      ),
                      validator: (val) {
                        if (val!.isEmpty) {
                          return Messages.passValidate;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: space20),
                    CustomTextFormField(
                      controller: _newPasswordController,
                      labelText: "كلمة المرور الجديدة",
                      obscureText: viewNewPassword == false ? true : false,
                      hasBorder: true,
                      iconPrefix: Icon(
                        Icons.person_3_outlined,
                        color: AppColors.app,
                      ),
                      iconSuffix: InkWell(
                        onTap: () {
                          setState(() {
                            viewNewPassword = !viewNewPassword;
                          });
                        },
                        child: Icon(
                          viewPassword == false
                              ? Icons.visibility_outlined
                              : Icons.visibility_off_outlined,
                          color: AppColors.app,
                          size: 22,
                        ),
                      ),
                      validator: (val) {
                        if (val!.isEmpty || val.length < 8) {
                          return Messages.passValidate;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: space20),
                    // CustomTextFormField(
                    //   // controller: ,
                    //   labelText: "confirm_new_password".tr(),
                    //   obscureText: true,
                    //   prefixIcon: true,
                    //   hasBorder: true,
                    //   icon: Icon(Icons.lock_open_rounded, color: appColor),
                    // ),
                    // const SizedBox(height: spaceBetween),
                    // loginState.mapOrNull(loadingChangePassword: (_) => true) == true
                    //     ? const Center(
                    //         child: CircularProgressIndicator(color: appColor))
                    //     :
                    CustomButton(
                      text: "ارسال".tr(),
                      // condation: authState.changePassLoading,
                      ontap: () async {
                        if (_formKey.currentState!.validate() &&
                            _oldPasswordController.text.isNotEmpty) {
                          // await authCubit.changePassword(
                          //   context,
                          //   oldPassword: _oldPasswordController.text,
                          //   newPassword: _newPasswordController.text,
                          // );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
