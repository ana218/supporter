import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text.dart';
import '../../theme/theme.dart';
import 'custom_container_widget.dart';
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
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomContainerWidget(
                  width: 72,
                  height: 72,
                  color: AppColors.app.withValues(alpha: 0.08),
                  child: Icon(
                    Icons.inbox_outlined,
                    size: 34,
                    color: AppColors.app,
                  ),
                ),
                const SizedBox(height: space15),
                Text('No activity yet', style: AppText.bodyM),
                const SizedBox(height: space5),
                Text('Nothing to show for this filter', style: AppText.greyS),
              ],
            ),
          );
  }
}
