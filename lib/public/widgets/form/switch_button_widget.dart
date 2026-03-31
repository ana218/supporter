import 'package:flutter/material.dart';

import '../../../src/widget/pub_text_style.dart';
import '../../theme/app_colors.dart';
import '../../theme/theme.dart';
import '../const/custom_container_widget.dart';

class CustomSwitch extends StatefulWidget {
  const CustomSwitch({
    super.key,
    this.initValue = false,
    required this.onChanged,
    this.title,
    this.style,
  });
  final bool initValue;
  final String? title;
  final TextStyle? style;
  final ValueChanged<bool> onChanged;

  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch>
    with SingleTickerProviderStateMixin {
  Animation? _circleAnimation;
  AnimationController? _animationController;

  late bool _value;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10),
    );

    final isLeft = widget.initValue == false;

    _circleAnimation =
        AlignmentTween(
          begin: isLeft ? Alignment.centerLeft : Alignment.centerRight,
          end: isLeft ? Alignment.centerRight : Alignment.centerLeft,
        ).animate(
          CurvedAnimation(parent: _animationController!, curve: Curves.linear),
        );
  }

  @override
  void didUpdateWidget(covariant CustomSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.initValue != widget.initValue) {
      _value = widget.initValue;

      if (_value) {
        _animationController?.forward();
      } else {
        _animationController?.reverse();
      }
    }
  }

  @override
  dispose() {
    _animationController?.dispose(); // you need this
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: space5,
      children: [
        if (widget.title != null)
          PubTextStyle(widget.title, style: widget.style),
        AnimatedBuilder(
          animation: _animationController!,
          builder: (context, child) {
            return CustomContainerWidget(
              width: 45.0,
              height: 28.0,
              borderRadius: 24.0,
              boxShadow: false,
              onTap: () {
                if (_animationController!.isCompleted) {
                  _animationController!.reverse();
                } else {
                  _animationController!.forward();
                }
                _circleAnimation!.value == Alignment.centerLeft
                    ? widget.onChanged(true)
                    : widget.onChanged(false);
              },
              paddingType: const EdgeInsets.only(
                top: 2.0,
                bottom: 2.0,
                right: 2.0,
                left: 2.0,
              ),
              color: _circleAnimation!.value == Alignment.centerLeft
                  // widget.value == false
                  ? AppColors.grey.withOpacity(0.3)
                  : AppColors.green.withOpacity(0.3),
              alignment: _circleAnimation!.value == Alignment.centerLeft
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              child: Container(
                width: 20.0,
                height: 20.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _circleAnimation!.value == Alignment.centerLeft
                      // widget.value == false
                      ? AppColors.grey
                      : AppColors.green,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
