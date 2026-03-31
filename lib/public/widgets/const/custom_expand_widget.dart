import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';

class CustomExpandWidget extends StatefulWidget {
  const CustomExpandWidget({
    super.key,
    required this.main,
    required this.onExpande,
    this.bgColor,
    this.showArrowIcon = true,
    this.boxShadow = false,
    this.borderRadius,
    this.addWidgetInMain,
    this.onOpenExpande,
    this.margin,
  });

  final Color? bgColor;
  final bool? showArrowIcon;
  final bool boxShadow;
  final double? borderRadius;
  final Widget main;
  final Widget? addWidgetInMain;
  final Widget onExpande;
  final Function()? onOpenExpande;
  final double? margin;

  @override
  State<CustomExpandWidget> createState() => _CustomExpandWidgetState();
}

class _CustomExpandWidgetState extends State<CustomExpandWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      margin: widget.margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
                if (_isExpanded == true && widget.onOpenExpande != null) {
                  widget.onOpenExpande!();
                }
              });
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: widget.main),
                      if (widget.showArrowIcon == true) ...[
                        Icon(
                          _isExpanded == false
                              ? Icons.keyboard_arrow_down
                              : Icons.keyboard_arrow_up,
                          size: 25,
                          color: AppColors.grey1,
                        ),
                      ],
                    ],
                  ),
                ),
                if (widget.addWidgetInMain != null) ...[
                  widget.addWidgetInMain!,
                ],
              ],
            ),
          ),
          if (_isExpanded == true) ...[
            const SizedBox(height: space15),
            CustomContainerWidget(
              padding: 0,
              borderRadius: widget.borderRadius,
              boxShadow: widget.boxShadow,
              color: widget.bgColor,
              child: widget.onExpande,
            ),
          ],
        ],
      ),
    );
  }
}
