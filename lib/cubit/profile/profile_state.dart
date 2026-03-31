import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/profile/projects/projects_model.dart';
import '../../models/profile/skills/skills_model.dart';
import '../../public/shared/enum.dart';

part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(RequestStatus.initial) RequestStatus skillsStatus,
    @Default([]) List<SkillsModel?> skillsList,

    @Default(RequestStatus.initial) RequestStatus projectsStatus,
    @Default([]) List<ProjectsModel?> projectsList,

    // ========================================
    String? error,
    // ========================================
  }) = _ProfileState;

  const ProfileState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension ProfileStateX on ProfileState {
  bool get skillsLoading => skillsStatus == RequestStatus.loading;
  bool get projectsLoading => projectsStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
