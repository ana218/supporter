import '../../../models/public/assignee/assignee_model.dart';
import '../../../models/public/status/status_model.dart';
import '../../../public/helpers/dio_helper.dart';
import '../../../public/shared/strings.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class PublicApi {
  Future<ApiResult<List<AssigneeModel?>>> getAssigneeList({int? userId}) async {
    return PubApiFun.callApi<List<AssigneeModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.assignees,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"managerId": userId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => AssigneeModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<StatusModel?>>> getStatus() async {
    return PubApiFun.callApi<List<StatusModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.status,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => StatusModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }
}
