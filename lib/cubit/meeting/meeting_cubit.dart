import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/data/meeting/meeting_api.dart';
import '../../models/meeting/agenda/agenda_model.dart';
import '../../models/meeting/attendance users/attendance_users_model.dart';
import '../../models/meeting/initiatives/initiatives_model.dart';
import '../../models/meeting/projects by initiatives/projects_by_initiatives_model.dart';
import '../../models/meeting/review meeting/review_meeting_model.dart';
import '../../models/publice_model.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/messages.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import 'meeting_state.dart';

class MeetingCubit extends Cubit<MeetingState> with RouteAwareCubit {
  MeetingCubit() : super(MeetingState());

  final MeetingApi meetingApi = MeetingApi();

  // ============================================
  Future<void> getReviewMeeting() async {
    updateData(reviewMeetingStatus: RequestStatus.loading);
    final result = await meetingApi.getReviewMeeting();
    result.when(
      error: (error) => errorState(error, isReviewMeeting: true),
      success: (model) async {
        updateData(
          reviewMeetingStatus: RequestStatus.success,
          reviewMeetingList: model,
        );
        print("✅ reviewMeeting done");
      },
    );
  }

  Future<void> getInitiativesByUser() async {
    updateData(initiativesStatus: RequestStatus.loading);
    final result = await meetingApi.getInitiativesByUser(
      userId: Strings.userModel?.userId,
    );
    result.when(
      error: (error) => errorState(error, isInitiatives: true),
      success: (model) async {
        updateData(
          initiativesStatus: RequestStatus.success,
          initiativesList: model,
        );
        print("✅ initiatives done");
      },
    );
  }

  Future<void> getProjectsByInitiatives() async {
    updateData(projectStatus: RequestStatus.loading);
    final result = await meetingApi.getProjectsByInitiatives(
      initiativeId: state.initiativesSelect?.initiativeId,
    );
    result.when(
      error: (error) => errorState(error, isProject: true),
      success: (model) async {
        updateData(projectStatus: RequestStatus.success, projectList: model);
        print("✅ project done");
      },
    );
  }

  Future<void> getAttenUsers() async {
    updateData(attenUsersStatus: RequestStatus.loading);
    final result = await meetingApi.getAttenUsers();
    result.when(
      error: (error) => errorState(error, isAttenUsers: true),
      success: (model) async {
        updateData(
          attenUsersStatus: RequestStatus.success,
          attenUsersList: model,
        );
        print("✅ AttenUsers done");
      },
    );
  }

  Future<void> getAgenda(ReviewMeetingModel? item) async {
    updateData(agendaStatus: RequestStatus.loading);
    final result = await meetingApi.getAgenda(meetingId: item?.id);
    result.when(
      error: (error) => errorState(error, isAgenda: true),
      success: (model) async {
        updateData(
          agendaStatus: RequestStatus.success,
          getAgendaList: model,
          agendaList: model.isEmpty
              ? null
              : model.map((e) => e?.action).toList(),
        );
        print("✅ get agenda done");
      },
    );
  }

  Future<void> addMeeting(BuildContext context) async {
    updateData(addMeetingStatus: RequestStatus.loading);
    final result = await meetingApi.addMeeting(
      meetingName: state.meetingName,
      initiativeId: state.initiativesSelect?.initiativeId,
      projectId: state.projectSelect?.projectId,
      meetingDate: state.meetingDate,
      meetingStatus: state.meetingStatus ?? 2,
      attendees: state.attenUsersSelect.map((e) => e?.userId).toList(),
      agenda: state.agendaList,
    );
    result.when(
      error: (error) => errorState(error, isAddMeeting: true),
      success: (model) async {
        MessageToast.showSnackbar(Messages.success);
        updateData(
          addMeetingStatus: RequestStatus.success,
          resetAddMeeting: true,
        );
        print("✅ addMeeting done");
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> updateMeeting(BuildContext context) async {
    updateData(updateMeetingStatus: RequestStatus.loading);
    final result = await meetingApi.updateMeeting(
      meetingId: state.reviewMeetingSelect?.id,
      meetingName: state.meetingName,
      initiativeId: state.initiativesSelect?.initiativeId,
      projectId: state.projectSelect?.projectId,
      meetingDate: state.meetingDate,
      meetingStatus: state.meetingStatus ?? 2,
      attendees: state.attenUsersSelect.map((e) => e?.userId).toList(),
      agenda: state.agendaList,
    );
    result.when(
      error: (error) => errorState(error, isUpdateMeeting: true),
      success: (model) async {
        MessageToast.showSnackbar(Messages.success);
        final updateItemStatus = state.reviewMeetingSelect?.copyWith(
          meetingName: state.meetingName,
          initiativeId: state.initiativesSelect?.initiativeId,
          initiativeName: state.initiativesSelect?.initiativeName,
          projectId: state.projectSelect?.projectId,
          projectName: state.projectSelect?.projectName,
          meetingDate: state.meetingDate,
          meetingFlag: state.meetingStatus.toString(),
          assignAttendees: state.attenUsersSelect,
        );

        final updatedList = state.reviewMeetingList
            .map(
              (e) => e?.id == updateItemStatus?.id
                  ? e?.copyWith(
                      meetingName: state.meetingName,
                      initiativeId: state.initiativesSelect?.initiativeId,
                      initiativeName: state.initiativesSelect?.initiativeName,
                      projectId: state.projectSelect?.projectId,
                      projectName: state.projectSelect?.projectName,
                      meetingDate: state.meetingDate,
                      meetingFlag: state.meetingStatus.toString(),
                      assignAttendees: state.attenUsersSelect,
                    )
                  : e,
            )
            .toList();

        updateData(
          updateMeetingStatus: RequestStatus.success,
          reviewMeetingSelect: updateItemStatus,
          reviewMeetingList: updatedList,
          resetAddMeeting: true,
          resetReviewMeetingFilterList: true,
        );
        print("✅ updateMeeting done");
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> deleteMeeting(ReviewMeetingModel? item) async {
    updateData(deleteMeetingStatus: RequestStatus.loading);
    final result = await meetingApi.deleteMeeting(meetingId: item?.id);
    result.when(
      error: (error) => errorState(error, isDeleteMeeting: true),
      success: (model) async {
        final index = state.reviewMeetingList.indexWhere(
          (e) => e?.id == item?.id,
        );
        final updatedList = List<ReviewMeetingModel?>.from(
          state.reviewMeetingList,
        );
        // حذفه من selected list
        if (index != -1) {
          updatedList.removeAt(index);
        }
        updateData(
          deleteMeetingStatus: RequestStatus.success,
          reviewMeetingList: updatedList,
        );
        MessageToast.showSnackbar(Messages.success);

        print("✅ deleteMeeting done");
      },
    );
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? deleteMeetingStatus,
    RequestStatus? reviewMeetingStatus,
    bool resetReviewMeetingList = false,
    List<ReviewMeetingModel?>? reviewMeetingList,

    bool resetReviewMeetingFilterList = false,
    List<ReviewMeetingModel?>? reviewMeetingFilterList,
    LocalStatusModel? localStatusSelect,

    bool resetReviewMeetingSelect = false,
    ReviewMeetingModel? reviewMeetingSelect,

    RequestStatus? initiativesStatus,
    bool resetInitiativesList = false,
    List<InitiativesModel?>? initiativesList,
    bool resetInitiativesSelect = false,
    InitiativesModel? initiativesSelect,

    RequestStatus? projectStatus,
    bool resetProjectList = false,
    List<ProjectsByInitiativesModel?>? projectList,
    bool resetProjectSelect = false,
    ProjectsByInitiativesModel? projectSelect,

    RequestStatus? attenUsersStatus,
    bool resetAttenUsersList = false,
    List<AttenUsersModel?>? attenUsersList,
    bool resetAttenUsersSelect = false,
    List<AttenUsersModel?>? attenUsersSelect,

    RequestStatus? agendaStatus,
    bool resetGetAgendaList = false,
    List<AgendaModel?>? getAgendaList,

    RequestStatus? updateMeetingStatus,
    RequestStatus? addMeetingStatus,
    bool resetAddMeeting = false,
    String? meetingName,
    String? meetingDate,
    int? meetingStatus,

    bool resetAgenda = false,
    String? agenda,
    bool resetAgendaList = false,
    List<String?>? agendaList,
    String? error,
  }) {
    emit(
      state.copyWith(
        deleteMeetingStatus: deleteMeetingStatus ?? state.deleteMeetingStatus,
        reviewMeetingStatus: reviewMeetingStatus ?? state.reviewMeetingStatus,
        reviewMeetingList: resetReviewMeetingList
            ? []
            : (reviewMeetingList ?? state.reviewMeetingList),

        reviewMeetingFilterList:
            resetReviewMeetingList || resetReviewMeetingFilterList
            ? null
            : (reviewMeetingFilterList ?? state.reviewMeetingFilterList),

        localStatusSelect:
            resetReviewMeetingList || resetReviewMeetingFilterList
            ? null
            : (localStatusSelect ?? state.localStatusSelect),

        reviewMeetingSelect: resetReviewMeetingSelect
            ? null
            : (reviewMeetingSelect ?? state.reviewMeetingSelect),

        initiativesStatus: initiativesStatus ?? state.initiativesStatus,
        initiativesList: resetInitiativesList || resetAddMeeting
            ? []
            : (initiativesList ?? state.initiativesList),
        initiativesSelect:
            resetInitiativesSelect ||
                resetAddMeeting ||
                resetReviewMeetingFilterList
            ? null
            : (initiativesSelect ?? state.initiativesSelect),

        projectStatus: projectStatus ?? state.projectStatus,
        projectList: resetProjectList || resetAddMeeting
            ? []
            : (projectList ?? state.projectList),
        projectSelect:
            resetProjectSelect ||
                resetAddMeeting ||
                resetReviewMeetingFilterList
            ? null
            : (projectSelect ?? state.projectSelect),

        attenUsersStatus: attenUsersStatus ?? state.attenUsersStatus,
        attenUsersList: resetAttenUsersList || resetAddMeeting
            ? []
            : (attenUsersList ?? state.attenUsersList),
        attenUsersSelect: resetAttenUsersSelect || resetAddMeeting
            ? []
            : (attenUsersSelect ?? state.attenUsersSelect),

        agendaStatus: agendaStatus ?? state.agendaStatus,
        getAgendaList: resetGetAgendaList || resetAddMeeting
            ? []
            : (getAgendaList ?? state.getAgendaList),

        updateMeetingStatus: updateMeetingStatus ?? state.updateMeetingStatus,

        addMeetingStatus: addMeetingStatus ?? state.addMeetingStatus,
        meetingName: resetAddMeeting || resetReviewMeetingFilterList
            ? null
            : (meetingName ?? state.meetingName),
        meetingStatus: resetAddMeeting
            ? null
            : (meetingStatus ?? state.meetingStatus),
        meetingDate: resetAddMeeting
            ? null
            : (meetingDate ?? state.meetingDate),

        agendaList: resetAgendaList || resetAddMeeting
            ? []
            : (agendaList ?? state.agendaList),
        agenda: resetAgenda || resetAddMeeting
            ? null
            : (agenda ?? state.agenda),

        error: error ?? state.error,
      ),
    );
  }

  void errorState(
    String error, {
    bool isDeleteMeeting = false,
    bool isReviewMeeting = false,
    bool isInitiatives = false,
    bool isProject = false,
    bool isAttenUsers = false,
    bool isAgenda = false,
    bool isAddMeeting = false,
    bool isUpdateMeeting = false,
  }) {
    PubFun.printJson("❌ Auth Error: $error");
    if (isDeleteMeeting) {
      updateData(
        deleteMeetingStatus: RequestStatus.error,
        resetReviewMeetingSelect: true,
        error: error,
      );
    }

    if (isReviewMeeting) {
      updateData(
        reviewMeetingStatus: RequestStatus.error,
        resetReviewMeetingList: true,
        error: error,
      );
    }
    if (isInitiatives) {
      updateData(
        initiativesStatus: RequestStatus.error,
        resetInitiativesList: true,
        resetInitiativesSelect: true,
        error: error,
      );
    }
    if (isProject) {
      updateData(
        projectStatus: RequestStatus.error,
        resetProjectList: true,
        resetProjectSelect: true,
        error: error,
      );
    }
    if (isAttenUsers) {
      updateData(
        attenUsersStatus: RequestStatus.error,
        resetAttenUsersList: true,
        resetAttenUsersSelect: true,
        error: error,
      );
    }
    if (isAgenda) {
      updateData(
        agendaStatus: RequestStatus.error,
        resetGetAgendaList: true,
        error: error,
      );
    }
    if (isAddMeeting) {
      updateData(
        addMeetingStatus: RequestStatus.error,
        resetAddMeeting: true,
        error: error,
      );
    }
    if (isUpdateMeeting) {
      updateData(
        updateMeetingStatus: RequestStatus.error,
        resetAddMeeting: true,
        error: error,
      );
    }

    MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) async {
    print("✅ Meeting: $routeName opened");
    if (routeName == AppRoutes.addMeetingScreen) {
      await getInitiativesByUser();
    }
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ Meeting: $routeName closed");
    if (routeName == AppRoutes.addMeetingScreen) {
      updateData(resetAddMeeting: true, resetReviewMeetingSelect: true);
    }
  }

  // ============================================
  void selectInitiatives(String? val) async {
    final item = state.initiativesList.firstWhere(
      (e) => e?.initiativeName == val,
    );
    updateData(initiativesSelect: item);
    getProjectsByInitiatives();
  }

  void selectUser(bool isSelect, AttenUsersModel? user) {
    final updatedUser = user?.copyWith(isSelect: isSelect);

    final index = state.attenUsersList.indexWhere((e) => e?.id == user?.id);

    final updatedList = List<AttenUsersModel?>.from(state.attenUsersList);

    if (index != -1) {
      updatedList[index] = updatedList[index]?.copyWith(isSelect: isSelect);
    }

    final updatedSelectedList = isSelect
        ? [...state.attenUsersSelect, updatedUser]
        : state.attenUsersSelect.where((e) => e?.id != user?.id).toList();

    updateData(
      attenUsersList: updatedList,
      attenUsersSelect: updatedSelectedList,
      resetAttenUsersSelect: !isSelect,
    );
  }

  void removeSelectUser(AttenUsersModel? user) {
    final index = state.attenUsersList.indexWhere((e) => e?.id == user?.id);

    final indexSelect = state.attenUsersSelect.indexWhere(
      (e) => e?.id == user?.id,
    );

    final updatedList = List<AttenUsersModel?>.from(state.attenUsersList);

    final updatedSelectedList = List<AttenUsersModel?>.from(
      state.attenUsersSelect,
    );

    // تحديث حالة المستخدم في الليست الأساسية
    if (index != -1) {
      updatedList[index] = updatedList[index]?.copyWith(isSelect: false);
    }

    // حذفه من selected list
    if (indexSelect != -1) {
      updatedSelectedList.removeAt(indexSelect);
    }

    updateData(
      attenUsersList: updatedList,
      attenUsersSelect: updatedSelectedList,
      resetAttenUsersSelect: updatedSelectedList.isEmpty,
    );
  }

  void addAgendaList() {
    if (state.agenda?.isNotEmpty ?? false) {
      final updatedAgendaList = [...state.agendaList, state.agenda];
      updateData(agendaList: updatedAgendaList, resetAgenda: true);
    }
  }

  void removeAgendaListItem(String? agenda) {
    final index = state.agendaList.indexWhere((e) => e == agenda);

    final updatedList = List<String?>.from(state.agendaList);

    // حذفه من selected list
    if (index != -1) {
      updatedList.removeAt(index);
    }

    updateData(agendaList: updatedList, resetAgenda: updatedList.isEmpty);
  }

  void updateReviwMeeting(ReviewMeetingModel? item) async {
    getAgenda(item);
    updateData(
      reviewMeetingSelect: item,
      meetingStatus: int.tryParse(item?.meetingFlag ?? ''),
      initiativesSelect: InitiativesModel(
        initiativeId: item?.initiativeId,
        initiativeName: item?.initiativeName,
      ),
      projectSelect: ProjectsByInitiativesModel(
        projectId: item?.projectId,
        projectName: item?.projectName,
      ),
      meetingName: item?.meetingName,
      meetingDate: item?.meetingDate,
      attenUsersSelect: item?.assignAttendees,
    );
  }

  void filterActivity() {
    final list = state.reviewMeetingList.where((item) {
      final meetingNameMatch = state.meetingName == null
          ? true
          : item?.meetingName?.toLowerCase().contains(
              state.meetingName?.toLowerCase() ?? 'n',
            );

      final initiativeMatch = state.initiativesSelect == null
          ? true
          : item?.initiativeId == state.initiativesSelect?.initiativeId;

      final projectMatch = state.projectSelect == null
          ? true
          : item?.projectId == state.projectSelect?.projectId;

      final statusMeeting = item?.meetingFlag == '0'
          ? 'C'
          : item?.meetingFlag == '1'
          ? 'D'
          : 'P';
      final statusMatch = state.localStatusSelect == null
          ? true
          : statusMeeting.toLowerCase().contains(
              state.localStatusSelect?.code.toLowerCase() ?? '',
            );

      return (meetingNameMatch ?? true) &&
          initiativeMatch &&
          projectMatch &&
          statusMatch;
    }).toList();
    updateData(reviewMeetingFilterList: list);
  }
}
