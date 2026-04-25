import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supporter/public/theme/theme.dart';

import '../../../cubit/financial/financial_cubit.dart';
import '../../../cubit/financial/financial_state.dart';
import '../../../models/financial/financial_model.dart';
import '../../../public/routes/routes.dart';
import '../../../public/widgets/const/navigation.dart';
import '../../../public/widgets/const/publice_list_view.dart';
import '../widget/stack_floating_widget.dart';
import 'widget/financial_widget.dart';

const _demoFinancialItems = [
  FinancialModel(
    id: '1',
    name: 'Car Loan',
    totalAmount: 150000,
    amountPaid: 45000,
    currency: 'EGP',
    startDate: '2023-01-01',
    endDate: '2026-01-01',
    nextPaymentDate: '2024-05-01',
    installments: [
      InstallmentModel(
        id: 'i1',
        date: '2024-02-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i2',
        date: '2024-03-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i3',
        date: '2024-04-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i4',
        date: '2024-05-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: false,
      ),
      InstallmentModel(
        id: 'i5',
        date: '2024-06-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: false,
      ),
    ],
  ),
  FinancialModel(
    id: '2',
    name: 'Home Appliances',
    totalAmount: 24000,
    amountPaid: 18000,
    currency: 'EGP',
    startDate: '2023-06-01',
    endDate: '2024-06-01',
    nextPaymentDate: '2024-05-15',
    installments: [
      InstallmentModel(
        id: 'i6',
        date: '2023-07-01',
        amount: 2000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i7',
        date: '2023-08-01',
        amount: 2000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i8',
        date: '2023-09-01',
        amount: 2000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i9',
        date: '2024-04-01',
        amount: 2000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i10',
        date: '2024-05-01',
        amount: 2000,
        currency: 'EGP',
        isPaid: false,
      ),
      InstallmentModel(
        id: 'i11',
        date: '2024-06-01',
        amount: 2000,
        currency: 'EGP',
        isPaid: false,
      ),
    ],
  ),
  FinancialModel(
    id: '3',
    name: 'Personal Loan',
    totalAmount: 50000,
    amountPaid: 5000,
    currency: 'EGP',
    startDate: '2024-03-01',
    endDate: '2025-03-01',
    nextPaymentDate: '2024-05-01',
    installments: [
      InstallmentModel(
        id: 'i12',
        date: '2024-03-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i13',
        date: '2024-04-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: false,
      ),
      InstallmentModel(
        id: 'i14',
        date: '2024-05-01',
        amount: 5000,
        currency: 'EGP',
        isPaid: false,
      ),
    ],
  ),
  FinancialModel(
    id: '4',
    name: 'Mortgage',
    totalAmount: 2000000,
    amountPaid: 400000,
    currency: 'EGP',
    startDate: '2020-01-01',
    endDate: '2035-01-01',
    nextPaymentDate: '2024-05-01',
    installments: [
      InstallmentModel(
        id: 'i15',
        date: '2024-02-01',
        amount: 20000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i16',
        date: '2024-03-01',
        amount: 20000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i17',
        date: '2024-04-01',
        amount: 20000,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i18',
        date: '2024-05-01',
        amount: 20000,
        currency: 'EGP',
        isPaid: false,
      ),
    ],
  ),
  FinancialModel(
    id: '5',
    name: 'Laptop Installment',
    totalAmount: 18000,
    amountPaid: 18000,
    currency: 'EGP',
    startDate: '2023-01-01',
    endDate: '2024-01-01',
    installments: [
      InstallmentModel(
        id: 'i19',
        date: '2023-04-01',
        amount: 4500,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i20',
        date: '2023-07-01',
        amount: 4500,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i21',
        date: '2023-10-01',
        amount: 4500,
        currency: 'EGP',
        isPaid: true,
      ),
      InstallmentModel(
        id: 'i22',
        date: '2024-01-01',
        amount: 4500,
        currency: 'EGP',
        isPaid: true,
      ),
    ],
  ),
];

class FinancialPage extends StatelessWidget {
  const FinancialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FinancialCubit, FinancialState>(
      builder: (context, state) {
        return StackFloatingWidget(
          onTapFloating: () => Navigation.push(context, AppRoutes.addFinancial),
          child: PublicListView<FinancialModel>(
            padding: space15,
            shrinkWrap: true,
            primary: false,
            condition: true, // state.financialList.isNotEmpty,
            isLoading: state.financialLoading,
            items: _demoFinancialItems, // state.financialList,
            // initFunction: () => cubit.getFinancialList(),
            itemBuilder: (BuildContext context, item, int index) {
              return FinancialWidget(item: item);
            },
          ),
        );
      },
    );
  }
}
