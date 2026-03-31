import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/meeting/agenda/agenda_model.dart';
import '../../models/meeting/attendance users/attendance_users_model.dart';
import '../../models/meeting/initiatives/initiatives_model.dart';
import '../../models/meeting/projects by initiatives/projects_by_initiatives_model.dart';
import '../../models/meeting/review meeting/review_meeting_model.dart';
import '../../models/publice_model.dart';
import '../../public/shared/enum.dart';

part 'meeting_state.freezed.dart';

@freezed
class MeetingState with _$MeetingState {
  const factory MeetingState({
    @Default(RequestStatus.initial) RequestStatus deleteMeetingStatus,

    @Default(RequestStatus.initial) RequestStatus reviewMeetingStatus,
    @Default([]) List<ReviewMeetingModel?> reviewMeetingList,

    List<ReviewMeetingModel?>? reviewMeetingFilterList,
    LocalStatusModel? localStatusSelect,

    ReviewMeetingModel? reviewMeetingSelect,

    // ========================================
    @Default(RequestStatus.initial) RequestStatus initiativesStatus,
    @Default([]) List<InitiativesModel?> initiativesList,
    InitiativesModel? initiativesSelect,

    // ========================================
    @Default(RequestStatus.initial) RequestStatus projectStatus,
    @Default([]) List<ProjectsByInitiativesModel?> projectList,
    ProjectsByInitiativesModel? projectSelect,

    // ========================================
    @Default(RequestStatus.initial) RequestStatus attenUsersStatus,
    @Default([]) List<AttenUsersModel?> attenUsersList,
    @Default([]) List<AttenUsersModel?> attenUsersSelect,

    // ========================================
    @Default(RequestStatus.initial) RequestStatus agendaStatus,
    @Default([]) List<AgendaModel?> getAgendaList,

    // ========================================
    @Default(RequestStatus.initial) RequestStatus updateMeetingStatus,
    @Default(RequestStatus.initial) RequestStatus addMeetingStatus,
    int? meetingStatus,
    String? meetingName,
    String? meetingDate,
    String? agenda,
    @Default([]) List<String?> agendaList,
    // ========================================
    String? error,
  }) = _MeetingState;

  const MeetingState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension MeetingStateX on MeetingState {
  bool get deleteMeetingLoading => deleteMeetingStatus == RequestStatus.loading;
  bool get reviewMeetingLoading => reviewMeetingStatus == RequestStatus.loading;
  bool get initiativesLoading => initiativesStatus == RequestStatus.loading;
  bool get projectLoading => projectStatus == RequestStatus.loading;
  bool get attenUsersLoading => attenUsersStatus == RequestStatus.loading;
  bool get agendaLoading => agendaStatus == RequestStatus.loading;
  bool get addMeetingLoading => addMeetingStatus == RequestStatus.loading;
  bool get updateMeetingLoading => updateMeetingStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
