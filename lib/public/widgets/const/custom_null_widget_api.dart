import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../theme/app_text.dart';
import 'loding.dart';

class CustomNullWidgetAPI extends StatelessWidget {
  const CustomNullWidgetAPI({
    super.key,
    required this.condition,
    required this.isLoading,
    this.nullText,
    required this.child,
  });

  final bool condition;
  final bool isLoading;
  final String? nullText;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? genericLoadingWidgetForCarousalWithShimmerEffect(context)
        // Center(child: CircularProgressIndicator(color: AppColors.app))
        : condition
        ? child
        : Center(
            child: Text(nullText ?? "No Data Found".tr(), style: AppText.bodyM),
          );
  }
}
