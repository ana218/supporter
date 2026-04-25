import 'package:flutter/material.dart';

import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/theme.dart';
import '../../../../public/widgets/const/custom_app_bar.dart';
import '../../../../public/widgets/const/custom_button.dart';
import '../../../../public/widgets/form/custom_date_picker_widget.dart';
import '../../../public/widgets/form/app_form_widget.dart';

class AddFinancialPage extends StatefulWidget {
  const AddFinancialPage({super.key});

  @override
  State<AddFinancialPage> createState() => _AddFinancialPageState();
}

class _AddFinancialPageState extends State<AddFinancialPage> {
  String _name = '';
  String _totalAmount = '';
  String _amountPaid = '';
  String _currency = 'EGP';
  String _startDate = '';
  // String _endDate = '';
  String _nextPaymentDate = '';

  static const _currencies = ['EGP', 'USD', 'EUR', 'GBP', 'SAR', 'AED'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(title: Strings.addFinancial),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: space20, vertical: 24),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppFormWidget(
              text: Strings.financialName,
              hint: Strings.financialNameHint,
              value: _name,
              onChanged: (val) => setState(() => _name = val),
            ),
            Row(
              spacing: space10,
              children: [
                Expanded(
                  flex: 2,
                  child: AppFormWidget(
                    text: Strings.totalAmount,
                    hint: '0.00',
                    value: _totalAmount,
                    keyboardType: TextInputType.number,
                    iconSuffix: const Icon(
                      Icons.payments_outlined,
                      color: Colors.grey,
                      size: 18,
                    ),
                    onChanged: (val) => setState(() => _totalAmount = val),
                  ),
                ),
                Expanded(
                  child: AppFormWidget(
                    text: Strings.currency,
                    hint: _currency,
                    items: _currencies,
                    newValue: (val) =>
                        setState(() => _currency = val ?? _currency),
                  ),
                ),
              ],
            ),
            Row(
              spacing: space10,
              children: [
                Expanded(
                  child: AppFormWidget(
                    text: Strings.periodicity,
                    hint: Strings.periodicity,
                    value: _nextPaymentDate,
                    items: [
                      'Monthly',
                      'Quarterly',
                      'Semi-Annually',
                      'Annually',
                    ],
                  ),
                ),
                Expanded(
                  child: AppFormWidget(
                    text: Strings.instalmentAmount,
                    hint: '0.00',
                    value: _amountPaid,
                    keyboardType: TextInputType.number,
                    onChanged: (val) => setState(() => _amountPaid = val),
                  ),
                ),
              ],
            ),
            Row(
              spacing: space10,
              children: [
                Expanded(
                  child: AppFormWidget(
                    text: Strings.startDate,
                    hint: 'yyyy-MM-dd',
                    value: _startDate,
                    closeKeyBoard: true,
                    iconSuffix: const Icon(
                      Icons.calendar_today_outlined,
                      color: Colors.grey,
                      size: 18,
                    ),
                    onTap: () => customDatePickerWidget(
                      context,
                      selectedDate: (val) => setState(() => _startDate = val),
                    ),
                  ),
                ),
                Expanded(
                  child: AppFormWidget(
                    text: Strings.count,
                    hint: Strings.count,
                    value: _nextPaymentDate,
                    keyboardType: TextInputType.number,
                  ),
                  //    AppFormWidget(
                  //     text: Strings.endDate,
                  //     hint: 'yyyy-MM-dd',
                  //     value: _endDate,
                  //     closeKeyBoard: true,
                  //     iconSuffix: const Icon(
                  //       Icons.calendar_today_outlined,
                  //       color: Colors.grey,
                  //       size: 18,
                  //     ),
                  //     onTap: () => customDatePickerWidget(
                  //       context,
                  //       selectedDate: (val) => setState(() => _endDate = val),
                  //     ),
                  //   ),
                ),
              ],
            ),
            // AppFormWidget(
            //   text: Strings.nextPayment,
            //   hint: 'yyyy-MM-dd  (${Strings.optional})',
            //   value: _nextPaymentDate,
            //   closeKeyBoard: true,
            //   iconSuffix: const Icon(
            //     Icons.payments_outlined,
            //     color: Colors.grey,
            //     size: 18,
            //   ),
            //   onTap: () => customDatePickerWidget(
            //     context,
            //     selectedDate: (val) => setState(() => _nextPaymentDate = val),
            //   ),
            // ),
            AppFormWidget(
              text: Strings.alartDaysBeforePayment,
              hint: '${Strings.alartDaysBeforePayment} (e.g. 5)',
              value: _nextPaymentDate,
              keyboardType: TextInputType.number,

              onTap: () {},
            ),

            const SizedBox(height: 8),
            CustomButton(text: Strings.save, ontap: _onSave),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  void _onSave() {
    // TODO: wire to cubit.createFinancial(...)
    Navigator.of(context).pop();
  }
}
