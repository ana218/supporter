import 'package:flutter/material.dart';

import '../../../src/widget/pub_text_style.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

class CustomTabBarWidget extends StatefulWidget {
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
    this.height,
    this.circularView = true,
    this.isScrollable = false,
    this.fullWeight = false,
    this.boxShadow = false,
  });

  final Color? color;
  final Color? unselectedLabelColor;
  final Color? indicatorColor;
  final Color? labelColor;
  final TextStyle? labelStyle;
  final int length;
  final double? height;
  final List<String> tabs;
  final List<Widget> children;
  final bool circularView;
  final Function(int)? onTap;
  final bool isScrollable;
  final bool fullWeight;
  final bool boxShadow;
  final EdgeInsetsGeometry? margin;

  @override
  State<CustomTabBarWidget> createState() => _CustomTabBarWidgetState();
}

class _CustomTabBarWidgetState extends State<CustomTabBarWidget> {
  int tabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.length,
      child: Column(
        children: [
          CustomContainerWidget(
            boxShadow: widget.boxShadow,
            height: widget.height ?? 40,
            padding: 0,
            borderRadius: space10,
            color: widget.color ?? Colors.transparent,
            marginType:
                widget.margin ?? const EdgeInsets.symmetric(vertical: space5),
            child: TabBar(
              physics: const BouncingScrollPhysics(),
              isScrollable: widget.isScrollable,
              tabAlignment: widget.fullWeight
                  ? TabAlignment.fill
                  : TabAlignment.center,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab, // لازم تكون tab
              indicatorColor: widget.circularView
                  ? widget.indicatorColor ?? Colors.transparent
                  : widget.indicatorColor ?? AppColors.app,
              indicatorWeight: widget.circularView ? .1 : 0,
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 0),
              indicator: widget.circularView
                  ? null
                  : BoxDecoration(
                      color: AppColors.app,
                      borderRadius: BorderRadius.circular(space10),
                    ),
              labelPadding: const EdgeInsets.symmetric(horizontal: 5),
              // labelColor: widget.labelColor ?? AppColors.black,
              labelStyle:
                  widget.labelStyle ??
                  AppText.whiteS.copyWith(fontWeight: FontWeight.w800),
              unselectedLabelColor:
                  widget.unselectedLabelColor ?? AppColors.black,
              onTap: (index) {
                setState(() => tabIndex = index);
                widget.onTap?.call(index);
              },
              tabs: widget.tabs.asMap().entries.map((e) {
                int index = e.key;
                String value = e.value;
                "$index - $value";
                return widget.circularView
                    ? CustomContainerWidget(
                        paddingType: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 10,
                        ),
                        color: index == tabIndex
                            ? AppColors.app
                            : AppColors.white,
                        alignment: Alignment.center,
                        borderRadius: 20,
                        child: Text(
                          value,
                          strutStyle: StrutStyle(
                            height: 1.3,
                            forceStrutHeight: true,
                          ),
                        ),
                      )
                    : Center(child: PubTextStyle(value));
              }).toList(),
            ),
          ),
          Expanded(child: TabBarView(children: widget.children)),
        ],
      ),
    );
  }
}
