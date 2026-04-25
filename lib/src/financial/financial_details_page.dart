import 'package:flutter/material.dart';

import '../../../models/financial/financial_model.dart';
import '../../../public/shared/strings.dart';
import '../../../public/theme/app_colors.dart';
import '../../../public/theme/app_text.dart';
import '../../../public/theme/theme.dart';
import '../../../public/widgets/const/custom_app_bar.dart';
import '../../../public/widgets/const/custom_container_widget.dart';
import '../nav_bar/custom_scaffold_widget.dart';
import '../widget/pub_text_style.dart';

class FinancialDetailsPage extends StatelessWidget {
  const FinancialDetailsPage({super.key, this.item});
  final FinancialModel? item;

  @override
  Widget build(BuildContext context) {
    final currency = item?.currency ?? '';
    final progress = item?.progress ?? 0.0;

    return CustomScaffoldWidget(
      appBar: CustomAppBar(title: Strings.financialDetails),
      body: ListView(
        padding: const EdgeInsets.all(space15),
        children: [
          CustomContainerWidget(
            boxShadow: true,
            child: Column(
              spacing: space15,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PubTextStyle(item?.name ?? '—', style: AppText.bodyL),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress.clamp(0.0, 1.0),
                    minHeight: 8,
                    backgroundColor: AppColors.grey1,
                    color: progress >= 1.0 ? AppColors.green : AppColors.app,
                  ),
                ),
                Text(
                  '${(progress * 100).toStringAsFixed(0)}% ${Strings.paid}',
                  style: AppText.titleS,
                ),
                const Divider(height: 1),
                _InfoRow(
                  label: Strings.totalAmount,
                  value:
                      '${item?.totalAmount?.toStringAsFixed(2) ?? '—'} $currency',
                  valueStyle: AppText.bodyM,
                ),
                _InfoRow(
                  label: Strings.amountPaid,
                  value:
                      '${item?.amountPaid?.toStringAsFixed(2) ?? '—'} $currency',
                  valueStyle: AppText.greenS,
                ),
                _InfoRow(
                  label: Strings.remaining,
                  value:
                      '${item?.amountRemaining.toStringAsFixed(2) ?? '—'} $currency',
                  valueStyle: AppText.orangeS,
                ),
                const Divider(height: 1),
                _InfoRow(
                  label: Strings.startDate,
                  value: item?.startDate ?? '—',
                ),
                _InfoRow(label: Strings.endDate, value: item?.endDate ?? '—'),
                if (item?.nextPaymentDate != null)
                  _InfoRow(
                    label: Strings.nextPayment,
                    value: item!.nextPaymentDate!,
                    valueStyle: AppText.orangeS,
                    icon: Icons.payments_outlined,
                    iconColor: AppColors.orange,
                  ),
              ],
            ),
          ),
          if (item?.installments.isNotEmpty == true) ...[
            const SizedBox(height: space15),
            PubTextStyle(Strings.installments, style: AppText.bodyM),
            const SizedBox(height: space10),
            ...item!.installments.map(
              (inst) => _InstallmentWidget(item: inst, currency: currency),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.valueStyle,
    this.icon,
    this.iconColor,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppText.greyS),
        Row(
          spacing: 4,
          children: [
            if (icon != null)
              Icon(icon, size: 14, color: iconColor ?? AppColors.grey),
            Text(value, style: valueStyle ?? AppText.bodyS),
          ],
        ),
      ],
    );
  }
}

class _InstallmentWidget extends StatelessWidget {
  const _InstallmentWidget({required this.item, required this.currency});
  final InstallmentModel item;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      boxShadow: true,
      marginType: const EdgeInsets.only(bottom: space10),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: item.isPaid
                  ? AppColors.green.withValues(alpha: 0.12)
                  : AppColors.orange.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              item.isPaid
                  ? Icons.check_circle_outline
                  : Icons.schedule_outlined,
              color: item.isPaid ? AppColors.green : AppColors.orange,
              size: 20,
            ),
          ),
          const SizedBox(width: space15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(item.date ?? '—', style: AppText.bodyS),
                Text(
                  '${item.amount?.toStringAsFixed(2) ?? '—'} $currency',
                  style: AppText.greyS,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: item.isPaid
                  ? AppColors.green.withValues(alpha: 0.12)
                  : AppColors.orange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              item.isPaid ? Strings.paid : Strings.notPaid,
              style: (item.isPaid ? AppText.greenS : AppText.orangeS).copyWith(
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
