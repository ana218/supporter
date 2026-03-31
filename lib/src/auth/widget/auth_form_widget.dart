import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/auth/auth_cubit.dart';
import '../../../cubit/auth/auth_state.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/form/custom_text_form_field.dart';

class AuthFormWidget extends StatefulWidget {
  const AuthFormWidget({
    super.key,
    this.logo = true,
    this.attachImage = false,
    this.userName = false,
    this.email = true,
    this.phone = false,
    this.password = true,
    this.confirmPass = false,
  });
  final bool logo;
  final bool attachImage;
  final bool userName;
  final bool email;
  final bool phone;
  final bool password;
  final bool confirmPass;

  @override
  State<AuthFormWidget> createState() => _AuthFormWidgetState();
}

class _AuthFormWidgetState extends State<AuthFormWidget> {
  bool viewPassword = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {},
      builder: (context, authState) {
        final authCubit = context.read<AuthCubit>();
        return Column(
          spacing: space15,
          children: [
            // if (widget.attachImage)
            // CustomImageWidget(
            //   file: authState.image,
            //   image: Strings.userModel?.imageUrl,
            //   width: 80,
            //   height: 80,
            //   boxShadow: true,
            //   borderRadius: 100,
            //   color: AppColors.white,
            //   stackAlignment: AlignmentGeometry.bottomRight,
            //   stackWidget: CustomContainerWidget(
            //     padding: space5,
            //     child: Icon(Icons.edit, size: 20, color: AppColors.app),
            //   ),
            //   onTap: () => bottomSheetWidget(
            //     context,
            //     Strings.chooseAttach,
            //     minHeight: .2,
            //     (scroll) => AttachBottomSheetWidget(
            //       scrollController: scroll,
            //       showMulti: false,
            //       showFile: false,
            //       quality: 70,
            //       onAttachmentPicked: (result) {
            //         print('result == $result');
            //         authCubit.updateData(image: result);
            //       },
            //     ),
            //   ),
            // ),
            // if (widget.userName)
            //   CustomTextFormField(
            //     initialValue: Strings.userModel?.fname ?? authState.name,
            //     onChanged: (val) => authCubit.updateData(name: val),
            //     labelText: Strings.userName,
            //     hasBorder: true,
            //     boxShadow: false,
            //     iconPrefix: Icon(
            //       Icons.person_3_outlined,
            //       color: AppColors.grey,
            //     ),
            //   ),
            if (widget.email)
              CustomTextFormField(
                initialValue: Strings.userModel?.email ?? authState.email,
                onChanged: (val) => authCubit.updateData(email: val),
                labelText: Strings.email,
                hasBorder: true,
                boxShadow: false,
                keyboardType: TextInputType.emailAddress,
                iconPrefix: Icon(Icons.email_outlined, color: AppColors.grey),
              ),
            // if (widget.phone)
            //   CustomTextFormField(
            //     initialValue: Strings.userModel?.phone ?? authState.phone,
            //     onChanged: (val) => authCubit.updateData(phone: val),
            //     labelText: Strings.phone,
            //     hasBorder: true,
            //     boxShadow: false,
            //     keyboardType: TextInputType.phone,
            //     iconPrefix: Icon(Icons.phone_outlined, color: AppColors.grey),
            //   ),
            if (widget.password)
              CustomTextFormField(
                textInputAction: TextInputAction.done,
                initialValue: authState.password,
                onChanged: (val) => authCubit.updateData(password: val),
                labelText: Strings.password,
                hasBorder: true,
                boxShadow: false,
                obscureText: viewPassword == false ? true : false,
                iconPrefix: Icon(
                  Icons.lock_open_rounded,
                  color: AppColors.grey,
                ),
                iconSuffix: InkWell(
                  onTap: () => setState(() => viewPassword = !viewPassword),
                  child: Icon(
                    viewPassword == false
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: AppColors.grey,
                    size: 22,
                  ),
                ),
              ),
            // if (widget.confirmPass)
            //   CustomTextFormField(
            //     initialValue: authState.confirmPassword,
            //     onChanged: (val) => authCubit.updateData(confirmPassword: val),
            //     labelText: Strings.confirmPass,
            //     hasBorder: true,
            //     boxShadow: false,
            //     obscureText: viewPassword == false ? true : false,
            //     iconPrefix: Icon(
            //       Icons.lock_open_rounded,
            //       color: AppColors.grey,
            //     ),
            //     iconSuffix: InkWell(
            //       onTap: () => setState(() => viewPassword = !viewPassword),
            //       child: Icon(
            //         viewPassword == false
            //             ? Icons.visibility_outlined
            //             : Icons.visibility_off_outlined,
            //         color: AppColors.grey,
            //         size: 22,
            //       ),
            //     ),
            //   ),
          ],
        );
      },
    );
  }
}
