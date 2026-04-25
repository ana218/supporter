import 'package:flutter/material.dart';
import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/theme/theme.dart';

class ForumHeaderSearchWidget extends StatelessWidget {
  const ForumHeaderSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.grey.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(space10),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Strings.findDiscussions',
                hintStyle: AppText.greyM.copyWith(fontSize: 14),
                prefixIcon: Icon(Icons.search, color: AppColors.grey, size: 20),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: space15,
                  vertical: 10,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: space10),
        ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.app,
            foregroundColor: AppColors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(space10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            minimumSize: const Size(0, 40),
          ),
          icon: const Icon(Icons.add, size: 18),
          label: Text(
            Strings.getStarted,
            style: AppText.titleB.copyWith(
              fontSize: 14,
              color: AppColors.white,
            ),
          ),
        ),
      ],
    );
  }
}
