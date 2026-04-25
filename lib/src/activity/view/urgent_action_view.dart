import 'package:flutter/material.dart';

import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../widget/urgent_item_widget.dart';

class UrgentActionView extends StatelessWidget {
  const UrgentActionView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      padding: 0,
      margin: space15,
      color: AppColors.red.withOpacity(0.08),
      hasBorder: true,
      borderColor: AppColors.red.withOpacity(0.5),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Icon(
                  Icons.notifications_active,
                  color: AppColors.red,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Text('Strings.urgentActionRequired', style: AppText.redL),
              ],
            ),
          ),
          Divider(
            color: AppColors.grey.withOpacity(0.1),
            height: 1,
            thickness: 1,
          ),
          UrgentItemWidget(
            icon: Icons.flight,
            iconColor: Colors.blueAccent,
            title: "Sherif — Passport",
            subtitle: "Expires: 2026-03-15",
            status: "Expiring Soon",
            statusColor: Colors.orange,
          ),
          Divider(
            color: AppColors.grey.withOpacity(0.1),
            height: 1,
            thickness: 1,
            indent: 16,
            endIndent: 16,
          ),
          UrgentItemWidget(
            icon: Icons.directions_car,
            iconColor: Colors.blueAccent,
            title: "Toyota — Car Insurance",
            subtitle: "Expires: 2026-04-01",
            status: "Expiring Soon",
            statusColor: Colors.orange,
          ),
          Divider(
            color: AppColors.grey.withOpacity(0.1),
            height: 1,
            thickness: 1,
            indent: 16,
            endIndent: 16,
          ),
          UrgentItemWidget(
            icon: Icons.directions_car,
            iconColor: AppColors.red,
            title: "Sherif — Driver License",
            subtitle: "Expires: 2025-06-01",
            status: "Expired",
            statusColor: AppColors.red,
            statusFilled: true,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
