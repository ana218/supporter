import 'package:flutter/material.dart';

import '../../../../models/financial/financial_model.dart';
import '../../../../public/routes/routes.dart';
import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/theme/theme.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';
import '../../../../public/widgets/const/navigation.dart';
import '../../widget/pub_text_style.dart';

class FinancialWidget extends StatelessWidget {
  const FinancialWidget({super.key, this.item});
  final FinancialModel? item;

  @override
  Widget build(BuildContext context) {
    final progress = item?.progress ?? 0.0;
    final currency = item?.currency ?? '';

    return CustomContainerWidget(
      boxShadow: true,
      onTap: () =>
          Navigation.push(context, AppRoutes.financialDetails, arguments: item),
      child: Column(
        spacing: space10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PubTextStyle(item?.name ?? '—', style: AppText.bodyM),
              if (item?.nextPaymentDate != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.orange.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    Strings.due,
                    style: AppText.orangeS.copyWith(fontSize: 10),
                  ),
                ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: space5,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress.clamp(0.0, 1.0),
                  minHeight: 6,
                  backgroundColor: AppColors.grey1,
                  color: progress >= 1.0 ? AppColors.green : AppColors.app,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${Strings.amountPaid}: ${item?.amountPaid?.toStringAsFixed(2) ?? '—'} $currency',
                    style: AppText.greyS,
                  ),
                  Text(
                    '${item?.totalAmount?.toStringAsFixed(2) ?? '—'} $currency',
                    style: AppText.bodyS,
                  ),
                ],
              ),
            ],
          ),
          const Divider(height: 1),
          Row(
            spacing: space5,
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 14,
                color: AppColors.grey,
              ),
              Text(
                '${item?.startDate ?? '—'}  →  ${item?.endDate ?? '—'}',
                style: AppText.greyS,
              ),
            ],
          ),
          if (item?.nextPaymentDate != null)
            Row(
              spacing: space5,
              children: [
                Icon(
                  Icons.payments_outlined,
                  size: 14,
                  color: AppColors.orange,
                ),
                Text(
                  '${Strings.nextPayment}: ${item!.nextPaymentDate!}',
                  style: AppText.orangeS,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
