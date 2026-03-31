import 'package:flutter/material.dart';

import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/theme.dart';
import '../const/bottom_sheet_widget.dart';
import 'custom_text_form_field.dart';

class SearchFilterWidget extends StatefulWidget {
  const SearchFilterWidget({
    super.key,
    this.filterContentWidget,
    this.filterName,
    this.autofocus = false,
    this.enabled = true,
    this.closeKeyBoard = false,
    this.hasBorder = false,
    this.searchController,
    this.onFieldSubmitted,
    this.onTap,
    this.onTapClose,
    this.margin,
    this.fillColor,
    this.search,
    this.searchValue,
    this.keyboardType,
    this.onChanged,
    this.initFunction,
    this.iconPrefix,
    this.prefixIconPadding,
  });

  final Widget? filterContentWidget;
  final String? filterName;
  final String? search;
  final String? searchValue;
  final TextEditingController? searchController;
  // final String? initialValue;

  final bool? hasBorder;
  final bool autofocus;
  final bool enabled;
  final bool closeKeyBoard;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;
  final void Function()? onTapClose;
  final double? margin;
  final Color? fillColor;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final Function()? initFunction;
  final Widget? iconPrefix;
  final double? prefixIconPadding;

  @override
  State<SearchFilterWidget> createState() => _SearchFilterWidgetState();
}

class _SearchFilterWidgetState extends State<SearchFilterWidget> {
  TextEditingController search = TextEditingController();
  @override
  void initState() {
    search = TextEditingController(text: widget.searchValue);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(widget.margin ?? 0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: CustomTextFormField(
              controller: search,
              // widget.initialValue != null
              //     ? widget.searchController
              //     : null,
              // initialValue: widget.initialValue,
              onChanged: widget.onChanged,
              // onChanged: (_) => setState(() => widget.searchController.text),
              labelText: widget.search ?? Strings.search,
              hasBorder: widget.hasBorder,
              keyboardType: widget.keyboardType,
              autofocus: widget.autofocus,
              enabled: widget.enabled,
              closeKeyBoard: widget.closeKeyBoard,
              iconPrefix:
                  widget.iconPrefix ??
                  Icon(Icons.search, color: AppColors.black),
              iconSuffix:
                  widget.searchController != null || search.text.isNotEmpty
                  ? InkWell(
                      onTap: () => setState(() {
                        widget.searchController?.text = "";
                        search.clear();
                        if (widget.onTapClose != null) {
                          widget.onTapClose!();
                        }
                      }),
                      child: Icon(Icons.close, color: AppColors.black),
                    )
                  : null,
              color: AppColors.white,
              onTap: widget.onTap,
              onFieldSubmitted: widget.onFieldSubmitted,
              prefixIconPadding: widget.prefixIconPadding,
            ),
          ),
          if (widget.filterContentWidget != null) ...[
            const SizedBox(width: space10),
            Expanded(
              flex: 1,
              child: InkWell(
                onTap: () {
                  if (widget.initFunction != null) {
                    widget.initFunction!();
                  }
                  bottomSheetWidget(
                    context,
                    widget.filterName ?? Strings.filter,
                    (scrollController) => widget.filterContentWidget!,
                    color: Theme.of(context).scaffoldBackgroundColor,
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(space10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.filter_alt_outlined,
                        color: Theme.of(context).cardColor,
                        size: 20,
                      ),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          widget.filterName ?? Strings.filter,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
