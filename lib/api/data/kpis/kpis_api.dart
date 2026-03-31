import '../../../models/kpis/activity meeting kpi/activity_meeting_kpi_model.dart';
import '../../../models/kpis/time sheet kpi/time_sheet_kpi_model.dart';
import '../../../public/helpers/dio_helper.dart';
import '../../../public/shared/strings.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class KpisApi {
  Future<ApiResult<ActivityMeetingKpiModel?>> getActivityKpis({
    int? userId,
    int? year,
    int? month,
  }) async {
    return PubApiFun.callApi<ActivityMeetingKpiModel?>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.activityKpis,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"userId": userId, "year": year, "month": month},
      ),
      returnJson: (json) =>
          ActivityMeetingKpiModel.fromJson((json as List).first),
    );
  }

  Future<ApiResult<ActivityMeetingKpiModel?>> getMeetingKpis({
    int? userId,
    int? year,
    int? month,
  }) async {
    return PubApiFun.callApi<ActivityMeetingKpiModel?>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.meetingKpis,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"userId": userId, "year": year, "month": month},
      ),
      returnJson: (json) =>
          ActivityMeetingKpiModel.fromJson((json as List).first),
    );
  }

  Future<ApiResult<TimeSheetKpiModel?>> getTimeSheetKpis({
    int? userId,
    int? year,
    int? month,
  }) async {
    return PubApiFun.callApi<TimeSheetKpiModel?>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.timeSheetKpis,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"employeeId": userId, "year": year, "month": month},
      ),
      returnJson: (json) => TimeSheetKpiModel.fromJson((json as List).first),
    );
  }
}
