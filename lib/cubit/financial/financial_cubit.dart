import 'package:flutter_bloc/flutter_bloc.dart';

import '../../public/routes/app_route_observer.dart';
import '../../public/shared/enum.dart';
import 'financial_state.dart';

class FinancialCubit extends Cubit<FinancialState> with RouteAwareCubit {
  FinancialCubit() : super(const FinancialState());

  // final AccountsApi _api = AccountsApi();

  // Future<void> getAnalytics({int? groupId}) async {
  //   updateData(analyticsStatus: RequestStatus.loading);
  //   final result = await _api.getAnalytics(
  //     groupId: groupId ?? Strings.groupModel?.id,
  //   );
  //   result.when(
  //     error: (e) {
  //       PubFun.printJson("❌ Analytics Error: $e");
  //       updateData(analyticsStatus: RequestStatus.error, error: e);
  //       MessageToast.showSnackbar(e, isError: true);
  //     },
  //     success: (analytics) {
  //       updateData(
  //         analyticsStatus: RequestStatus.success,
  //         analytics: analytics,
  //       );
  //       PubFun.printJson("✅ Analytics loaded");
  //     },
  //   );
  // }

  void updateData({
    RequestStatus? financialStatus,
    bool financialListReset = false,
    List<String>? financialList,
    String? error,
  }) {
    emit(
      state.copyWith(
        financialStatus: financialStatus ?? state.financialStatus,
        financialList: financialListReset
            ? []
            : (financialList ?? state.financialList),
        error: error ?? state.error,
      ),
    );
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    // TODO: implement onPageClosed
  }

  @override
  void onPageOpened(String routeName, {Object? args}) {
    // TODO: implement onPageOpened
  }
}
