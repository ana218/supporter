import 'package:flutter/material.dart';
import '../../../../public/shared/strings.dart';
import '../../../../public/theme/app_colors.dart';
import '../../../public/widgets/const/custom_app_bar.dart';
import '../../../public/widgets/const/custom_button.dart';
import '../../../public/widgets/form/app_form_widget.dart';
import 'widgets/add_doc_header_section.dart';

class AddDocPage extends StatelessWidget {
  const AddDocPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(title: Strings.addDoc),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          children: [
            const AddDocHeaderSection(),
            const SizedBox(height: 16),
            Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppFormWidget(
                  text: Strings.docLabel,
                  hint: Strings.docLabelHint,
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.docType,
                  hint: Strings.docTypeHint,
                  items: ['', '', ''],
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.docNumber,
                  hint: Strings.docNumberHint,
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.issuingCountry,
                  hint: Strings.issuingCountryHint,
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.issuingAuthority,
                  hint: Strings.issuingAuthorityHint,
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.issueDate,
                  hint: Strings.issueDateHint,
                  iconSuffix: Icon(
                    Icons.calendar_today_outlined,
                    color: AppColors.grey,
                  ),
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.expiryDate,
                  hint: Strings.expiryDateHint,
                  iconSuffix: Icon(
                    Icons.calendar_today_outlined,
                    color: AppColors.grey,
                  ),
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),

                Row(
                  spacing: 16,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      flex: 2,
                      child: AppFormWidget(
                        text: Strings.renewalCost,
                        hint: Strings.renewalCostHint,
                        keyboardType: TextInputType.number,
                        value: '',
                        // onChanged: (val) => authCubit.updateData(email: val),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: AppFormWidget(
                        text: Strings.currencyLabel,
                        hint: "EGP",
                        items: ['EGP', 'USD', 'EUR'],
                        value: '',
                        // onChanged: (val) => authCubit.updateData(email: val),
                      ),
                    ),
                  ],
                ),
                AppFormWidget(
                  text: Strings.storageMode,
                  hint: Strings.cloudOnlyDefault,
                  items: [Strings.cloudOnlyDefault, 'Local Only', 'Sync All'],
                  iconPrefix: Icon(
                    Icons.cloud_outlined,
                    color: AppColors.white,
                  ),
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
                AppFormWidget(
                  text: Strings.tags,
                  hint: Strings.tagsHint,
                  value: '',
                  // onChanged: (val) => authCubit.updateData(email: val),
                ),
              ],
            ),
            const SizedBox(height: 32),
            CustomButton(text: Strings.save, ontap: () {}),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
