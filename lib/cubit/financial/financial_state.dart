import 'package:freezed_annotation/freezed_annotation.dart';

import '../../public/shared/enum.dart';

part 'financial_state.freezed.dart';

@freezed
class FinancialState with _$FinancialState {
  const factory FinancialState({
    @Default(RequestStatus.initial) RequestStatus financialStatus,
    @Default([]) List<String> financialList,
    String? error,
  }) = _FinancialState;

  const FinancialState._();
}

extension FinancialStateX on FinancialState {
  bool get financialLoading => financialStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
