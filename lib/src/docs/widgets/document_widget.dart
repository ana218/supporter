import 'package:flutter/material.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../public/routes/routes.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../../../public/widgets/const/navigation.dart';

class DocumentWidget extends StatelessWidget {
  const DocumentWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.date,
    required this.status,
  });

  final Widget icon;
  final String title;
  final String subtitle;
  final String date;
  final String status;

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    Color dateColor;

    if (status.toLowerCase().contains("expiring")) {
      statusColor = Colors.orange;
      dateColor = Colors.orangeAccent;
    } else if (status.toLowerCase().contains("expired")) {
      statusColor = AppColors.red;
      dateColor = AppColors.red;
    } else {
      statusColor = Colors.green;
      dateColor = AppColors.grey;
    }

    return CustomContainerWidget(
      padding: 16,
      borderRadius: 16,
      onTap: () => Navigation.push(context, AppRoutes.docDetails),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomContainerWidget(
            padding: 12,
            borderRadius: 12,
            color: AppColors.bg.withOpacity(0.05),
            child: icon,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppText.bodyM),
                const SizedBox(height: 4),
                Text(subtitle, style: AppText.greyS),
                const SizedBox(height: 8),
                Text(
                  '${Strings.expires}$date',
                  style: TextStyle(
                    color: dateColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
