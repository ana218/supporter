import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/auth/auth_cubit.dart';
import '../../../cubit/auth/auth_state.dart';
import '../../../public/shared/images.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/attachment/attach_bottom_sheet_widget.dart';
import '../../../public/widgets/const/bottom_sheet_widget.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/custom_image_widget.dart';
import '../../../public/widgets/form/app_form_widget.dart';

class AuthFormWidget extends StatefulWidget {
  const AuthFormWidget({
    super.key,
    this.logo = false,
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
          spacing: space20,
          children: [
            if (widget.logo) ...[
              CustomImageWidget(
                width: 100,
                height: 100,
                assetImage: Images.logo,
              ),
              Text(
                Strings.appName,
                style: AppText.bodyB.copyWith(fontSize: 22),
              ),
            ],
            if (widget.attachImage)
              CustomImageWidget(
                file: authState.image,
                // image: Strings.userModel?.imageUrl,
                width: 80,
                height: 80,
                boxShadow: true,
                borderRadius: 100,
                color: AppColors.white,
                stackAlignment: AlignmentGeometry.bottomRight,
                stackWidget: CustomContainerWidget(
                  padding: space5,
                  child: Icon(Icons.edit, size: 20, color: AppColors.app),
                ),
                onTap: () => bottomSheetWidget(
                  context,
                  Strings.chooseAttach,
                  minHeight: .2,
                  (scroll) => AttachBottomSheetWidget(
                    scrollController: scroll,
                    showMulti: false,
                    showFile: false,
                    quality: 70,
                    onAttachmentPicked: (result) {
                      print('result == $result');
                      authCubit.updateData(image: result);
                    },
                  ),
                ),
              ),
            if (widget.userName)
              AppFormWidget(
                hint: Strings.userName,
                value: authState.name,
                iconPrefix: Icon(
                  Icons.person_3_outlined,
                  color: AppColors.grey,
                ),
                onChanged: (val) => authCubit.updateData(name: val),
              ),
            if (widget.email)
              AppFormWidget(
                hint: Strings.email,
                value: authState.email,
                iconPrefix: Icon(Icons.email_outlined, color: AppColors.grey),
                onChanged: (val) => authCubit.updateData(email: val),
              ),

            if (widget.phone)
              AppFormWidget(
                hint: Strings.phone,
                value: authState.phone,
                iconPrefix: Icon(Icons.phone_outlined, color: AppColors.grey),
                onChanged: (val) => authCubit.updateData(phone: val),
                keyboardType: TextInputType.phone,
              ),

            if (widget.password)
              AppFormWidget(
                hint: Strings.password,
                value: authState.password,
                iconPrefix: Icon(
                  Icons.lock_open_rounded,
                  color: AppColors.grey,
                ),
                onChanged: (val) => authCubit.updateData(password: val),
                obscureText: viewPassword == false ? true : false,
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

            // CustomTextFormField(
            //   textInputAction: TextInputAction.done,
            //   initialValue: authState.password,
            //   onChanged: (val) => authCubit.updateData(password: val),
            //   labelText: Strings.password,
            //   hasBorder: true,
            //   boxShadow: false,
            //   obscureText: viewPassword == false ? true : false,
            //   iconPrefix: Icon(Icons.lock_open_rounded, color: AppColors.grey),
            //   iconSuffix: InkWell(
            //     onTap: () => setState(() => viewPassword = !viewPassword),
            //     child: Icon(
            //       viewPassword == false
            //           ? Icons.visibility_outlined
            //           : Icons.visibility_off_outlined,
            //       color: AppColors.grey,
            //       size: 22,
            //     ),
            //   ),
            // ),
            if (widget.confirmPass)
              AppFormWidget(
                hint: Strings.confirmPass,
                value: authState.confirmPass,
                iconPrefix: Icon(
                  Icons.lock_open_rounded,
                  color: AppColors.grey,
                ),
                onChanged: (val) => authCubit.updateData(confirmPass: val),
                obscureText: viewPassword == false ? true : false,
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
          ],
        );
      },
    );
  }
}
