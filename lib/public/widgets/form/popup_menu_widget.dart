import 'package:flutter/material.dart';

import '../../shared/strings.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../const/custom_container_widget.dart';

class PopupMenuWidget<T> extends StatelessWidget {
  const PopupMenuWidget({
    super.key,
    this.onSelected,
    this.filterName,
    this.menuList,
  });

  final void Function(T)? onSelected;
  final String? filterName;
  final List<T>? menuList;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      onSelected: onSelected,
      child: CustomContainerWidget(
        color: AppColors.appColor,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.filter_alt_outlined, color: AppColors.black, size: 20),
            Flexible(
              child: Text(
                filterName ?? Strings.filter,
                textAlign: TextAlign.center,
                style: AppText.bodyM,
              ),
            ),
          ],
        ),
      ),
      itemBuilder: (BuildContext context) {
        return menuList?.map((e) {
              return PopupMenuItem<T>(
                value: e,
                child: Text(e.toString(), style: AppText.bodyM),
              );
            }).toList() ??
            [];
      },
    );
  }
}
