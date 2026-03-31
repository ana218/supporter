import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../shared/messages.dart';
import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import '../const/custom_container_widget.dart';

class DropDownWidget extends StatefulWidget {
  const DropDownWidget({
    super.key,
    required this.labelText,
    required this.items,
    required this.newValue,
    this.resetV = false,
    this.fullWidth = true,
    this.initialValue,
    this.icon,
    this.hasBorder = false,
    this.childFullWidth = true,
    this.width,
    this.height,
    this.padding,
    this.enabled = true,
    this.isValid = false,
    this.isLoading = false,
    this.onOpened,
    this.marginType,
    this.color,
    this.boxShadow = true,
    this.borderRadius = 10,
  });

  final String? labelText;
  final String? initialValue;
  final bool resetV;
  final List<String?> items;
  final bool fullWidth;
  final double? width;
  final double? height;
  final double? padding;
  final double borderRadius;
  final IconData? icon;
  final Function(String?)? newValue;
  final Function()? onOpened;
  final bool isLoading;
  final bool hasBorder;
  final bool childFullWidth;
  final bool enabled;
  final bool isValid;
  final EdgeInsetsGeometry? marginType;
  final Color? color;
  final bool? boxShadow;

  @override
  State<DropDownWidget> createState() => _DropDownWidgetState();
}

class _DropDownWidgetState extends State<DropDownWidget> {
  String? v;
  bool isLoading = false;

  @override
  void didChangeDependencies() {
    v = widget.resetV == true ? null : v;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        isLoading = widget.isLoading;
      });
    });
    super.didChangeDependencies();
  }

  @override
  void didUpdateWidget(covariant DropDownWidget oldWidget) {
    v = widget.resetV == true ? null : v;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        isLoading = widget.isLoading;
      });
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomContainerWidget(
          color: widget.color,
          height: widget.height,
          marginType: widget.marginType,
          width: widget.fullWidth == true
              ? double.infinity
              : widget.width ?? MediaQuery.of(context).size.width / 2,
          hasBorder: widget.hasBorder,
          padding: widget.padding ?? space15,
          boxShadow: widget.boxShadow ?? false,
          borderRadius: widget.borderRadius,
          borderColor: v != null ? AppColors.app : AppColors.grey,
          child: PopupMenuButton<String>(
            offset: Offset(15, 35),
            enabled: widget.enabled,
            elevation: 2,
            color: AppColors.white,
            onOpened: widget.onOpened == null
                ? () {}
                : () => widget.onOpened!(),
            constraints: BoxConstraints(
              minWidth: 1.0 * 50.0,
              maxWidth: widget.childFullWidth == true
                  ? 1.0 * MediaQuery.of(context).size.width
                  : 1.0 * MediaQuery.of(context).size.width / 2,
              minHeight: 1.0 * 20.0,
              maxHeight: 1.0 * 160.0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(space10)),
            ),
            onSelected: (String newValue) {
              setState(() {
                v = newValue;
                widget.newValue?.call(newValue);
              });
            },
            itemBuilder: isLoading
                ? (context) {
                    return [];
                  }
                : (context) => widget.items.isEmpty
                      ? [
                          PopupMenuItem<String>(
                            enabled: true,
                            // value: "No_Data_Found qq".tr(),
                            height: space20,
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: Text(
                                "No Data Found".tr(),
                                style: AppText.bodyS,
                              ),
                            ),
                          ),
                        ]
                      : widget.items
                            .map(
                              (item) => PopupMenuItem<String>(
                                enabled: true,
                                value: item,
                                height: space20,
                                child: SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item ?? "No Data Found".tr(),
                                        style: AppText.bodyM,
                                      ),
                                      const SizedBox(height: space10),
                                      if (widget.items.last != item) ...[
                                        Divider(
                                          height: 1,
                                          thickness: 1,
                                          color: AppColors.grey.withOpacity(.5),
                                        ),
                                        const SizedBox(height: space10),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                            )
                            .toList(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (widget.icon != null) ...[
                        // const SizedBox(width: 5),
                        Icon(widget.icon, color: AppColors.app, size: space15),
                        const SizedBox(width: 15),
                      ],
                      Expanded(
                        child: Text(
                          v ??
                              widget.initialValue ??
                              widget.labelText ??
                              "Choose".tr(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: v != null || widget.initialValue != null
                              ? AppText.bodyM
                              : AppText.labelS,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: Strings.darkMode ? AppColors.app : AppColors.second,
                ),
              ],
            ),
          ),
        ),
        if (widget.isValid)
          Padding(
            padding: EdgeInsets.only(top: space10),
            child: Text(Messages.missingData, style: AppText.labelM),
          ),
      ],
    );
  }
}
