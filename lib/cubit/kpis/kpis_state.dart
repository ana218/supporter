import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/kpis/activity meeting kpi/activity_meeting_kpi_model.dart';
import '../../models/kpis/time sheet kpi/time_sheet_kpi_model.dart';
import '../../public/shared/enum.dart';

part 'kpis_state.freezed.dart';

@freezed
class KpisState with _$KpisState {
  const factory KpisState({
    @Default(RequestStatus.initial) RequestStatus activityKpisStatus,
    ActivityMeetingKpiModel? activityKpis,

    @Default(RequestStatus.initial) RequestStatus meetingKpisStatus,
    ActivityMeetingKpiModel? meetingKpis,

    @Default(RequestStatus.initial) RequestStatus timeSheetKpisStatus,
    TimeSheetKpiModel? timeSheetKpis,

    int? month,
    int? year,

    // ========================================
    String? error,
  }) = _KpisState;

  const KpisState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension KpisStateX on KpisState {
  bool get activityKpiLoading => activityKpisStatus == RequestStatus.loading;
  bool get meetingKpiLoading => meetingKpisStatus == RequestStatus.loading;
  bool get timeSheetKpiLoading => timeSheetKpisStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
