import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/validate.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import '../const/custom_container_widget.dart';

const Color textColor = Color(0xff290657);

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.controller,
    this.initialValue,
    this.labelText,
    this.hintText,
    this.formIcon,
    this.iconPrefix,
    this.iconSuffix,
    this.keyboardType,
    this.hasBorder = false,
    this.enabled = true,
    this.hasFillColor = true,
    this.minLines,
    this.maxLines,
    this.obscureText = false,
    this.hasValidation = false,
    this.validationMessage,
    this.onChanged,
    this.onTap,
    this.closeKeyBoard = false,
    this.autofocus = false,
    this.boxShadow = true,
    this.color,
    this.onFieldSubmitted,
    this.inputFormatters,
    this.suffixIconPadding,
    this.prefixIconPadding,
    this.contentPadding,
    this.fillColor,
    this.onTapOutside,
    this.validator,
    this.width,
    this.borderWidth,
    this.borderColor,
    this.textAlign,
    this.style,
    this.borderRadius = 10,
    this.textInputAction,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? labelText;
  final String? hintText;

  final Widget? formIcon;

  final Widget? iconPrefix;
  final double? prefixIconPadding;

  final Widget? iconSuffix;
  final double? suffixIconPadding;

  final double? contentPadding;
  final bool? hasBorder;
  final bool boxShadow;
  final bool? hasFillColor;
  final Color? fillColor;

  final int? minLines;
  final int? maxLines;
  final Color? color;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final bool closeKeyBoard;
  final bool enabled;
  final bool autofocus;
  final double borderRadius;
  final double? width;
  final double? borderWidth;
  final Color? borderColor;
  final TextAlign? textAlign;
  final TextStyle? style;

  final bool hasValidation;
  final String? Function(String?)? validator;
  final String? validationMessage;
  final Function()? onTap;
  final Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function(PointerDownEvent)? onTapOutside;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      padding: 0,
      width: width ?? double.infinity,
      color: Colors.transparent,
      borderRadius: borderRadius,
      boxShadow: boxShadow,
      child: TextFormField(
        textInputAction: textInputAction ?? TextInputAction.next,
        onChanged: onChanged,
        onTap: onTap,
        controller: initialValue != null ? null : controller,
        initialValue: initialValue,
        enabled: enabled,
        validator: !hasValidation
            ? null
            : validator ??
                  (val) => Validate.textForm(val, message: validationMessage),
        keyboardType: keyboardType,
        readOnly: closeKeyBoard,
        inputFormatters: inputFormatters,
        autofocus: autofocus,
        onFieldSubmitted: onFieldSubmitted,
        obscureText: obscureText,
        style: style ?? AppText.bodyM,
        textAlignVertical: TextAlignVertical.center,
        minLines: minLines ?? 1,
        maxLines: maxLines ?? 1,
        // onTapOutside: onTapOutside,
        onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
        textAlign: textAlign ?? TextAlign.start,
        decoration: InputDecoration(
          icon: formIcon,
          errorStyle: AppText.labelS,
          isDense: AppColors.isDenseTextField(context),
          filled: hasFillColor != null ? true : false,
          fillColor: fillColor ?? AppColors.white,
          isCollapsed: AppColors.isCollapsedTextField(context),
          suffixIcon: iconSuffix != null
              ? Padding(
                  padding: EdgeInsets.all(suffixIconPadding ?? space15),
                  child: iconSuffix,
                )
              : null,
          prefixIcon: iconPrefix != null
              ? Padding(
                  padding: EdgeInsets.all(prefixIconPadding ?? space15),
                  child: iconPrefix,
                )
              : null,
          alignLabelWithHint: AppColors.alignLabelWithHintTextField(context),
          labelText: labelText,
          labelStyle: AppText.labelS,
          hintText: hintText,
          hintStyle: AppText.labelS,
          counterStyle: AppText.counterStyleTextField,
          contentPadding: EdgeInsets.all(contentPadding ?? space15),
          enabledBorder: borderStyle(AppColors.grey),
          disabledBorder: borderStyle(AppColors.grey),
          errorBorder: borderStyle(Colors.red),
          focusedBorder: borderStyle(AppColors.second),
          focusedErrorBorder: borderStyle(Colors.red),
        ),
      ),
    );
  }

  InputBorder? borderStyle(Color color) {
    return OutlineInputBorder(
      borderSide: hasBorder == true
          ? BorderSide(
              color: borderColor ?? color.withOpacity(.5),
              width: borderWidth ?? 1.0,
            )
          : const BorderSide(color: Colors.transparent, width: 0.0),
      borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
    );
  }
}
