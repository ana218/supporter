import 'package:flutter/material.dart';

import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/form/search_filter_widget.dart';

class StackFloatingWidget<T> extends StatefulWidget {
  const StackFloatingWidget({
    super.key,
    required this.child,
    this.onTapFloating,
    this.onCloseSearch,
    this.onChangedSearch,
    this.onSubmittedSearch,
    this.filterContentWidget,
    this.floatingWidget,
    this.filterName,
    this.onSelected,
    this.clearButton,
    this.menuList,
    this.searchLabel,
    this.onTapFilter,
  });
  final Widget child;
  final Function()? onTapFloating;
  final Function()? onCloseSearch;
  final Function(String)? onChangedSearch;
  final Function(String)? onSubmittedSearch;
  final Widget? filterContentWidget;
  final Widget? floatingWidget;
  final String? filterName;
  final String? searchLabel;
  final Function()? onTapFilter;

  final void Function(T)? onSelected;
  final Function()? clearButton;
  final List<T>? menuList;

  @override
  State<StackFloatingWidget<T>> createState() => _StackFloatingWidgetState<T>();
}

class _StackFloatingWidgetState<T> extends State<StackFloatingWidget<T>> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Column(
          children: [
            if (widget.onSubmittedSearch != null) ...[
              SearchFilterWidget(
                marginType: EdgeInsets.symmetric(horizontal: space15),
                searchController: searchController,
                search: widget.searchLabel,
                onChanged: widget.onChangedSearch,
                onFieldSubmitted: widget.onSubmittedSearch,
                onTapClose: widget.onCloseSearch,
                filterName: widget.filterName ?? Strings.filter,
                filterContentWidget: widget.filterContentWidget,
                menuList: widget.menuList,
                onSelected: widget.onSelected,
                clearButton: widget.clearButton,
                onTapFilter: widget.onTapFilter,
              ),
            ],
            Expanded(child: widget.child),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(
            bottom: 50,
            left: space20,
            right: space20,
          ),
          child:
              widget.floatingWidget ??
              FloatingActionButton(
                backgroundColor: AppColors.app,
                onPressed: widget.onTapFloating,
                child: const Icon(Icons.add, color: Colors.white),
              ),
        ),
      ],
    );
  }
}
