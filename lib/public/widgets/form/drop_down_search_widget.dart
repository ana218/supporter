import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import '../const/bottom_sheet_widget.dart';
import '../const/custom_container_widget.dart';
import '../const/custom_null_widget_api.dart';
import 'custom_text_form_field.dart';
import 'search_filter_widget.dart';

class DropDownSearchWidget extends StatefulWidget {
  const DropDownSearchWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.items,
    required this.newValue,
    this.clearData = false,
    this.initFunction,
    this.validationMessage,
    this.condition,
    this.height,
    this.isLoading = false,
  });

  final TextEditingController controller;
  final String? labelText;
  final List<String?> items;
  final Function(String?)? newValue;
  final Function()? initFunction;
  final String? validationMessage;
  final bool clearData;
  final bool? condition;
  final bool isLoading;
  final double? height;

  @override
  State<DropDownSearchWidget> createState() => _DropDownSearchWidgetState();
}

class _DropDownSearchWidgetState extends State<DropDownSearchWidget> {
  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: widget.controller,
      hintText: widget.labelText ?? "Choose".tr(),
      iconSuffix: Icon(Icons.search, size: 25, color: AppColors.app),
      closeKeyBoard: widget.items.isNotEmpty,
      validationMessage: widget.validationMessage,
      onTap: widget.items.isEmpty
          ? null
          : () {
              // if (widget.initFunction != null) {
              //   widget.initFunction!();
              // }
              bottomSheetWidget(
                context,
                widget.labelText ?? "Choose".tr(),
                (scrollController) => SearchButtonSheet(
                  height: widget.height,
                  isLoading: widget.isLoading,
                  initFunction: widget.initFunction,
                  items: widget.items,
                  // clearData: widget.clearData,
                  onTapClose: () => widget.controller.clear(),
                  newValue: (selectedValue) =>
                      widget.newValue?.call(selectedValue),
                ),
                // SearchButtonSheet(
                //   items: widget.items,
                //   isLoading: widget.isLoading,
                //   newValue: (selectedValue) => widget.newValue?.call(selectedValue),
                //   //  (selectedValue) => setState(
                //   //   () => widget.controller.text = selectedValue ?? '',
                //   // ),
                // ),
              );
            },
    );
  }
}

//=======================
class SearchButtonSheet extends StatefulWidget {
  const SearchButtonSheet({
    super.key,
    required this.items,
    this.isLoading = false,
    this.newValue,
    this.searchText,
    this.clearData = false,
    this.onTapClose,
    this.onChanged,
    this.initFunction,
    this.searchFunction,
    this.iconPrefix,
    this.height,
  });

  final List<String?> items;
  final bool isLoading;
  final String? searchText;
  final bool clearData;
  final Function(String?)? newValue;
  final Function(String?)? onChanged;
  final Function()? onTapClose;
  final Function()? initFunction;
  final Function()? searchFunction;
  final Widget? iconPrefix;
  final double? height;

  @override
  State<SearchButtonSheet> createState() => _SearchButtonSheetState();
}

class _SearchButtonSheetState extends State<SearchButtonSheet> {
  final TextEditingController _searchController = TextEditingController();
  List<String?> _filteredItems = [];
  int _selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  @override
  void didUpdateWidget(covariant SearchButtonSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items != oldWidget.items) {
      _updateFilter('');
    }
    if (widget.items.isEmpty) {
      _clearData();
    }
  }

  Future<void> _initialize() async {
    _clearData(callOnClose: false);
    await widget.initFunction?.call();
    _updateFilter('');
  }

  void _clearData({bool callOnClose = true}) {
    _searchController.clear();
    _selectedIndex = -1;
    _filteredItems = List.from(widget.items);
    if (callOnClose) widget.onTapClose?.call();
    setState(() {});
  }

  void _updateFilter(String query) {
    final lowerQuery = query.toLowerCase();
    _filteredItems = query.isNotEmpty
        ? widget.items
              .where(
                (item) => item?.toLowerCase().contains(lowerQuery) ?? false,
              )
              .toList()
        : List.from(widget.items);

    if (widget.clearData && query.isEmpty) {
      _clearData();
    } else {
      setState(() {});
    }

    widget.onChanged?.call(query);
  }

  void _selectItem(int index, String? item) {
    _selectedIndex = index;
    _searchController.text = item ?? '';
    if (item?.isNotEmpty ?? false) {
      widget.newValue?.call(item);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final hasSearchFunction = widget.searchFunction != null;

    return Column(
      spacing: space15,
      children: [
        SearchFilterWidget(
          searchController: _searchController,
          search: widget.searchText,
          prefixIconPadding: 5,
          iconPrefix: hasSearchFunction
              ? widget.iconPrefix ??
                    CustomContainerWidget(
                      width: 30,
                      padding: 0,
                      color: AppColors.app,
                      onTap: widget.searchFunction,
                      child: Icon(Icons.search, color: AppColors.white),
                    )
              : Icon(Icons.search, color: AppColors.app),
          onChanged: _updateFilter,
          onTapClose: _clearData,
        ),
        SizedBox(
          height: widget.items.isEmpty
              ? widget.height ?? 50
              : widget.height ?? 150,
          child: CustomNullWidgetAPI(
            condition: _filteredItems.isNotEmpty,
            isLoading: widget.isLoading,
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: _filteredItems.length,
              separatorBuilder: (_, __) => SizedBox(height: space15),
              itemBuilder: (context, index) {
                final item = _filteredItems[index];
                final isSelected = index == _selectedIndex;

                return CustomContainerWidget(
                  hasBorder: true,
                  color: isSelected ? AppColors.app : null,
                  onTap: () => _selectItem(index, item),
                  child: Text(
                    item ?? '',
                    style: isSelected ? AppText.whiteS : AppText.bodyS,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
