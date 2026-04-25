import 'package:flutter/material.dart';

import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../public/widgets/const/custom_container_widget.dart';

class DocsFilterWidget extends StatelessWidget {
  const DocsFilterWidget({
    super.key,
    required this.title,
    required this.count,
    required this.isSelected,
    this.icon,
  });

  final String title;
  final int? count;
  final bool isSelected;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      paddingType: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: isSelected ? AppColors.app : AppColors.white,
      borderRadius: 20,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: 6)],
          Text(title, style: isSelected ? AppText.whiteS : AppText.greyS),
          if (count != null) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.white.withOpacity(0.2)
                    : AppColors.grey.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Text(
                count.toString(),
                style: isSelected
                    ? AppText.whiteS.copyWith(fontSize: 10)
                    : AppText.greyS.copyWith(fontSize: 10),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
