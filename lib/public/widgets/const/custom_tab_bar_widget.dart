import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

class CustomTabBarWidget extends StatelessWidget {
  const CustomTabBarWidget({
    super.key,
    required this.length,
    required this.tabs,
    required this.children,
    this.onTap,
    this.color,
    this.unselectedLabelColor,
    this.indicatorColor,
    this.labelColor,
    this.labelStyle,
    this.margin,
    this.isScrollable = false,
    this.fullWeight = false,
  });

  final Color? color;
  final Color? unselectedLabelColor;
  final Color? indicatorColor;
  final Color? labelColor;
  final TextStyle? labelStyle;
  final int length;
  final List<String> tabs;
  final List<Widget> children;
  final Function(int)? onTap;
  final bool isScrollable;
  final bool fullWeight;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: length,
      child: Column(
        children: [
          CustomContainerWidget(
            boxShadow: true,
            height: 50,
            padding: 0,
            borderRadius: space10,
            color: color ?? AppColors.white,
            marginType: margin ?? const EdgeInsets.symmetric(vertical: space15),
            child: TabBar(
              physics: const BouncingScrollPhysics(),
              isScrollable: isScrollable,
              tabAlignment: fullWeight
                  ? TabAlignment.fill
                  : TabAlignment.center,
              indicatorSize: TabBarIndicatorSize.tab, // لازم تكون tab
              indicatorColor: indicatorColor ?? AppColors.app,
              dividerColor: Colors.transparent,
              indicatorWeight: 0,
              indicator: BoxDecoration(
                color: AppColors.app,
                borderRadius: BorderRadius.circular(space10),
              ),
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 0),
              labelPadding: const EdgeInsets.symmetric(horizontal: 0),
              labelColor: labelColor ?? AppColors.black,
              labelStyle:
                  labelStyle ??
                  AppText.bodyS.copyWith(fontWeight: FontWeight.w800),
              unselectedLabelColor:
                  unselectedLabelColor ?? AppColors.black.withOpacity(0.3),
              onTap: onTap,
              tabs: tabs.map((e) => Center(child: Text(e))).toList(),
            ),
          ),
          Expanded(child: TabBarView(children: children)),
        ],
      ),
    );
  }
}
