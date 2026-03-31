import 'package:flutter_bloc/flutter_bloc.dart';

import '../../api/data/profile/profile_api.dart';
import '../../models/profile/projects/projects_model.dart';
import '../../models/profile/skills/skills_model.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> with RouteAwareCubit {
  ProfileCubit() : super(ProfileState());

  final ProfileApi profileApi = ProfileApi();

  // ============================================
  Future<void> getSkills() async {
    updateData(skillsStatus: RequestStatus.loading);
    final result = await profileApi.getSkills(
      userId: Strings.userModel?.userId,
    );
    result.when(
      error: (error) => errorState(error, isSkillsList: true),
      success: (model) async {
        updateData(skillsStatus: RequestStatus.success, skillsList: model);
        print("✅ Skills done");
      },
    );
  }

  Future<void> getProjects() async {
    updateData(projectsStatus: RequestStatus.loading);
    final result = await profileApi.getProjects(
      userId: Strings.userModel?.userId,
    );
    result.when(
      error: (error) => errorState(error, isProjectsList: true),
      success: (model) async {
        updateData(projectsStatus: RequestStatus.success, projectsList: model);
        print("✅ Projects done");
      },
    );
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? skillsStatus,
    bool resetSkillsList = false,
    List<SkillsModel?>? skillsList,

    RequestStatus? projectsStatus,
    bool resetProjectsList = false,
    List<ProjectsModel?>? projectsList,

    String? error,
  }) {
    emit(
      state.copyWith(
        skillsStatus: skillsStatus ?? state.skillsStatus,
        skillsList: resetSkillsList ? [] : (skillsList ?? state.skillsList),

        projectsStatus: projectsStatus ?? state.projectsStatus,
        projectsList: resetProjectsList
            ? []
            : (projectsList ?? state.projectsList),

        error: error ?? state.error,
      ),
    );
  }

  void errorState(
    String error, {
    bool isSkillsList = false,
    bool isProjectsList = false,
  }) {
    PubFun.printJson("❌ Auth Error: $error");
    if (isSkillsList) {
      updateData(
        skillsStatus: RequestStatus.error,
        resetSkillsList: true,
        error: error,
      );
    }
    if (isProjectsList) {
      updateData(
        projectsStatus: RequestStatus.error,
        resetProjectsList: true,
        error: error,
      );
    }

    MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) {
    print("✅ Profile: $routeName opened");
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ Profile: $routeName closed");
  }
}
