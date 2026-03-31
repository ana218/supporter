import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/public/assignee/assignee_model.dart';
import '../../models/public/status/status_model.dart';
import '../../public/shared/enum.dart';

part 'public_state.freezed.dart';

@freezed
class PublicState with _$PublicState {
  const factory PublicState({
    @Default(RequestStatus.initial) RequestStatus assigneeStatus,
    @Default([]) List<AssigneeModel?> assigneeList,
    @Default([]) List<AssigneeModel?> assigneeSelected,

    @Default(RequestStatus.initial) RequestStatus statusListStatus,
    @Default([]) List<StatusModel?> statusList,
    StatusModel? statusSelect,

    // ========================================
    String? error,
  }) = _PublicState;

  const PublicState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension PublicStateX on PublicState {
  bool get assigneeLoading => assigneeStatus == RequestStatus.loading;
  bool get statusListLoading => statusListStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
