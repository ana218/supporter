import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/data/public/public_api.dart';
import '../../models/public/assignee/assignee_model.dart';
import '../../models/public/status/status_model.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import 'public_state.dart';

class PublicCubit extends Cubit<PublicState> with RouteAwareCubit {
  PublicCubit() : super(PublicState());

  final PublicApi publicApi = PublicApi();

  // ============================================
  Future<void> getAssignee() async {
    updateData(assigneeStatus: RequestStatus.loading);
    final result = await publicApi.getAssigneeList(
      userId: Strings.userModel?.userId,
    );
    result.when(
      error: (error) => errorState(error, isAssigneeList: true),
      success: (model) async {
        updateData(assigneeStatus: RequestStatus.success, assigneeList: model);
        print("✅ assignee done");
      },
    );
  }

  Future<void> getStatus() async {
    updateData(statusListStatus: RequestStatus.loading);
    final result = await publicApi.getStatus();
    result.when(
      error: (error) => errorState(error, isStatusList: true),
      success: (model) async {
        updateData(statusListStatus: RequestStatus.success, statusList: model);
        print("✅ statusList done");
      },
    );
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? assigneeStatus,
    bool resetAssigneeList = false,
    List<AssigneeModel?>? assigneeList,
    bool resetAssigneeSelected = false,
    List<AssigneeModel?>? assigneeSelected,

    RequestStatus? statusListStatus,
    bool resetStatusList = false,
    List<StatusModel?>? statusList,
    bool resetStatusSelect = false,
    StatusModel? statusSelect,

    String? error,
  }) {
    emit(
      state.copyWith(
        assigneeStatus: assigneeStatus ?? state.assigneeStatus,
        assigneeList: resetAssigneeList
            ? []
            : (assigneeList ?? state.assigneeList),
        assigneeSelected: resetAssigneeSelected
            ? []
            : (assigneeSelected ?? state.assigneeSelected),

        statusListStatus: statusListStatus ?? state.statusListStatus,
        statusList: resetStatusList ? [] : (statusList ?? state.statusList),
        statusSelect: resetStatusSelect
            ? null
            : (statusSelect ?? state.statusSelect),
        error: error ?? state.error,
      ),
    );
  }

  void errorState(
    String error, {
    bool isAssigneeList = false,
    bool isStatusList = false,
  }) {
    PubFun.printJson("❌ Auth Error: $error");
    if (isAssigneeList) {
      updateData(
        assigneeStatus: RequestStatus.error,
        resetAssigneeList: true,
        error: error,
      );
    }
    if (isStatusList) {
      updateData(
        statusListStatus: RequestStatus.error,
        resetStatusList: true,
        resetStatusSelect: true,
        error: error,
      );
    }

    MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) {
    print("✅ Public: $routeName opened");
    if (routeName == AppRoutes.addActivityScreen) {
      getAssignee();
    }
    if (routeName == AppRoutes.activityDetailsScreen) {
      getStatus();
    }
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ Public: $routeName closed");
    if (routeName == AppRoutes.addActivityScreen) {
      updateData(resetAssigneeSelected: true);
    }
  }

  // ============================================
  void selectAll(bool isSelect) {
    final updatedList = state.assigneeList
        .map((e) => e?.copyWith(isSelect: isSelect))
        .toList();

    emit(
      state.copyWith(assigneeList: updatedList, assigneeSelected: updatedList),
    );
  }

  void selectUser(bool isSelect, AssigneeModel? user) {
    final updatedList = state.assigneeList
        .map(
          (e) =>
              e?.userId == user?.userId ? e?.copyWith(isSelect: isSelect) : e,
        )
        .toList();

    updateData(
      assigneeList: updatedList,
      resetAssigneeSelected: !isSelect,
      assigneeSelected: updatedList,
    );
  }
}
