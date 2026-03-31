import '../../../models/profile/projects/projects_model.dart';
import '../../../models/profile/skills/skills_model.dart';
import '../../../public/helpers/dio_helper.dart';
import '../../../public/shared/strings.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class ProfileApi {
  Future<ApiResult<List<SkillsModel?>>> getSkills({int? userId}) async {
    return PubApiFun.callApi<List<SkillsModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.skills,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"userId": userId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => SkillsModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<ProjectsModel?>>> getProjects({int? userId}) async {
    return PubApiFun.callApi<List<ProjectsModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.projects,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"userId": userId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => ProjectsModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }
}
