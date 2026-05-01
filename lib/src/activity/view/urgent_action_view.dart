import 'package:flutter/material.dart';

import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../widget/urgent_item_widget.dart';

class UrgentActionView extends StatelessWidget {
  const UrgentActionView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      padding: 0,
      marginType: const EdgeInsets.fromLTRB(space15, space15, space15, 0),
      color: AppColors.red.withValues(alpha: 0.06),
      hasBorder: true,
      borderColor: AppColors.red.withValues(alpha: 0.4),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.red.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.notifications_active,
                    color: AppColors.red,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 10),
                Text('Urgent Action Required', style: AppText.redM),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.red.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '3 items',
                    style: TextStyle(
                      color: AppColors.red,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            color: AppColors.red.withValues(alpha: 0.12),
            height: 1,
            thickness: 1,
          ),
          UrgentItemWidget(
            icon: Icons.flight,
            iconColor: Colors.blueAccent,
            title: 'Sherif — Passport',
            subtitle: 'Expires: 2026-03-15',
            status: 'Expiring Soon',
            statusColor: Colors.orange,
          ),
          Divider(
            color: AppColors.grey.withValues(alpha: 0.1),
            height: 1,
            thickness: 1,
            indent: 16,
            endIndent: 16,
          ),
          UrgentItemWidget(
            icon: Icons.directions_car,
            iconColor: Colors.blueAccent,
            title: 'Toyota — Car Insurance',
            subtitle: 'Expires: 2026-04-01',
            status: 'Expiring Soon',
            statusColor: Colors.orange,
          ),
          Divider(
            color: AppColors.grey.withValues(alpha: 0.1),
            height: 1,
            thickness: 1,
            indent: 16,
            endIndent: 16,
          ),
          UrgentItemWidget(
            icon: Icons.directions_car,
            iconColor: AppColors.red,
            title: 'Sherif — Driver License',
            subtitle: 'Expires: 2025-06-01',
            status: 'Expired',
            statusColor: AppColors.red,
            statusFilled: true,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
