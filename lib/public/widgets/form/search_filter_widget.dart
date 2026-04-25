import 'package:flutter/material.dart';

import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import '../const/bottom_sheet_widget.dart';
import '../const/custom_container_widget.dart';
import 'custom_text_form_field.dart';
import 'popup_menu_widget.dart';

class SearchFilterWidget<T> extends StatefulWidget {
  const SearchFilterWidget({
    super.key,
    this.filterContentWidget,
    this.filterName,
    this.autofocus = false,
    required this.searchController,
    this.onFieldSubmitted,
    this.onTapClose,
    this.margin,
    this.fillColor,
    this.search,
    this.keyboardType,
    this.onChanged,
    this.initFunction,
    this.iconPrefix,
    this.prefixIconPadding,
    this.marginType,
    this.onSelected,
    this.menuList,
    this.clearButton,
    this.onTapFilter,
  });

  final Widget? filterContentWidget;
  final Function()? clearButton;
  final String? filterName;
  final String? search;

  final bool? autofocus;
  final TextEditingController searchController;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTapClose;
  final double? margin;
  final EdgeInsetsGeometry? marginType;
  final Color? fillColor;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final Function()? initFunction;
  final Widget? iconPrefix;
  final double? prefixIconPadding;
  final Function()? onTapFilter;

  final void Function(T)? onSelected;
  final List<T>? menuList;

  @override
  State<SearchFilterWidget<T>> createState() => _SearchFilterWidgetState<T>();
}

class _SearchFilterWidgetState<T> extends State<SearchFilterWidget<T>> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.marginType ?? EdgeInsets.all(widget.margin ?? 0),
      // height: 45,
      child: Row(
        spacing: space10,
        children: [
          Expanded(
            flex: 3,
            child: CustomTextFormField(
              controller: widget.searchController,
              labelText: widget.search ?? Strings.search,
              fillColor: AppColors.white,
              hasBorder: true,
              keyboardType: widget.keyboardType,
              iconSuffix: widget.searchController.text.isNotEmpty
                  ? InkWell(
                      onTap: () => setState(() {
                        widget.searchController.text = "";
                        if (widget.onTapClose != null) {
                          widget.onTapClose!();
                        }
                      }),
                      child: Icon(Icons.close, color: AppColors.app),
                    )
                  : null,
              color: AppColors.app,
              onChanged: widget.onChanged,
              // onChanged: (_) => setState(() => widget.searchController.text),
              onFieldSubmitted: widget.onFieldSubmitted,
              prefixIconPadding: widget.prefixIconPadding,
              iconPrefix:
                  widget.iconPrefix ??
                  Icon(Icons.search, color: AppColors.black),
            ),
          ),
          if (widget.menuList?.isNotEmpty ?? false) ...[
            PopupMenuWidget<T>(
              filterName: widget.filterName,
              menuList: widget.menuList,
              onSelected: widget.onSelected,
            ),
          ],
          if (widget.filterContentWidget != null) ...[
            Expanded(
              child: CustomContainerWidget(
                color: AppColors.app,
                paddingType: EdgeInsets.symmetric(
                  horizontal: space10,
                  vertical: space15,
                ),
                onTap:
                    widget.onTapFilter ??
                    () {
                      if (widget.initFunction != null) {
                        widget.initFunction!();
                      }
                      bottomSheetWidget(
                        context,
                        widget.filterName ?? Strings.filter,
                        (scroll) => widget.filterContentWidget!,
                        minHeight: .4,
                        maxHeight: .7,
                        clearButton: widget.clearButton,
                        // color: AppColors.app,
                      );
                    },
                child: Row(
                  spacing: space5,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.filter_alt_outlined,
                      color: AppColors.black,
                      size: 20,
                    ),
                    Flexible(
                      child: Text(
                        widget.filterName ?? Strings.filter,
                        textAlign: TextAlign.center,
                        style: AppText.bodyM,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
