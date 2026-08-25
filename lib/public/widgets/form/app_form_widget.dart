import 'package:flutter/material.dart';

import '../../../src/widget/pub_text_style.dart';
import '../../theme/theme.dart';
import 'custom_text_form_field.dart';
import 'drop_down_widget.dart';

class AppFormWidget extends StatefulWidget {
  const AppFormWidget({
    super.key,
    this.text,
    this.hint,
    this.value,
    this.controller,
    this.closeKeyBoard = false,
    this.obscureText = false,
    this.iconPrefix,
    this.iconSuffix,
    this.onTap,
    this.onChanged,
    this.keyboardType,
    this.minLines,
    this.maxLines,
    this.items,
    this.newValue,
    this.validator,
    this.initfunction,
  });
  final String? text;
  final String? hint;
  final String? value;
  final int? minLines;
  final int? maxLines;
  final TextEditingController? controller;
  final List<String?>? items;
  final Function(String?)? newValue;

  final bool obscureText;
  final bool closeKeyBoard;
  final Widget? iconPrefix;
  final Widget? iconSuffix;
  final Function()? initfunction;
  final Function()? onTap;
  final Function(String)? onChanged;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  State<AppFormWidget> createState() => _AppFormWidgetState();
}

class _AppFormWidgetState extends State<AppFormWidget> {
  TextEditingController? value = TextEditingController();

  @override
  void initState() {
    // value?.text = widget.value ?? '';
    value = TextEditingController(text: widget.value ?? '');
    widget.initfunction?.call();
    super.initState();
  }

  @override
  void didUpdateWidget(covariant AppFormWidget oldWidget) {
    // value?.text = widget.value ?? '';
    if (widget.value != oldWidget.value && widget.value != value?.text) {
      value?.value = TextEditingValue(
        text: widget.value ?? '',
        selection: TextSelection.collapsed(offset: (widget.value ?? '').length),
      );
    }
    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: space10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.text != null) PubTextStyle(widget.text),
        if (widget.items?.isEmpty ?? true)
          CustomTextFormField(
            validator: widget.validator,
            controller: value ?? widget.controller,
            hintText: widget.hint,
            minLines: widget.minLines,
            maxLines: widget.maxLines,
            obscureText: widget.obscureText,
            closeKeyBoard: widget.closeKeyBoard,
            iconPrefix: widget.iconPrefix,
            iconSuffix: widget.iconSuffix,
            keyboardType: widget.keyboardType,
            onTap: widget.onTap,
            onChanged: widget.onChanged,
          ),
        if (widget.items != null && (widget.items?.isNotEmpty ?? true))
          DropDownWidget(
            labelText: widget.hint,
            initialValue: (value?.text.isEmpty ?? true) ? null : value?.text,
            resetV: widget.value != null ? true : false,
            items: widget.items ?? [],

            newValue: widget.newValue,
          ),
      ],
    );
  }
}
