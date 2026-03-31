import '../../../models/time sheet/generic active/generic_active_model.dart';
import '../../../models/time sheet/activities details/activities_details_model.dart';
import '../../../models/time sheet/manager time sheet/manager_time_sheet_model.dart';
import '../../../models/time sheet/time sheet/time_sheet_model.dart';
import '../../../models/time sheet/week ranges/week_ranges_model.dart';
import '../../../public/helpers/dio_helper.dart';
import '../../../public/shared/strings.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class TimeSheetApi {
  Future<ApiResult<List<WeekRangesModel?>>> getWeekRanges() async {
    return PubApiFun.callApi<List<WeekRangesModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.weekRanges,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => WeekRangesModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<TimeSheetModel?>>> getTimeSheet({
    int? employeeId,
    String? startDate,
    String? endDate,
  }) async {
    print('employeeId == $employeeId');
    print('startDate == $startDate');
    print('endDate == $endDate');

    return PubApiFun.callApi<List<TimeSheetModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.timeSheet,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {
          "employeeId": employeeId,
          "startDate": startDate,
          "endDate": endDate,
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => TimeSheetModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<GenericActiveModel?>>> getGenericActive() async {
    return PubApiFun.callApi<List<GenericActiveModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.genericActive,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => GenericActiveModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<ActivitiesDetailsModel?>>> getActivitiesDetails({
    int? userId,
  }) async {
    return PubApiFun.callApi<List<ActivitiesDetailsModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.activitiesDetails,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"userId": userId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => ActivitiesDetailsModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<bool>> addTimeSheet({
    int? activityId,
    int? activityType,
    String? dayDate,
    double? hours,
    String? comment,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.addTimeSheet,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: [
          {
            "activityId": activityId,
            "activityType": activityType,
            "dayDate": dayDate,
            "hours": hours,
            "comment": comment,
          },
        ],
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> submitTimeSheet({
    String? weekFrom,
    String? weekTo,
    List<int?>? timeSheetIds,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.submitTimeSheet,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {
          "weekFrom": weekFrom,
          "weekTo": weekTo,
          "timeSheetIds": timeSheetIds,
        },
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> updateTimeSheet({
    int? timeSheetId,
    int? activityId,
    int? activityType,
    String? dayDate,
    double? hours,
    String? comment,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.updateData(
        endPointUrl: ApiString.updateTimeSheet,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {
          'timeSheetId': timeSheetId,
          'activityId': activityId,
          'activityType': activityType,
          'dayDate': dayDate,
          'hours': hours,
          'comment': comment,
        },
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> deleteTimeSheet({int? timesheetId}) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.deleteData(
        endPointUrl: ApiString.deleteTimeSheet,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"timesheetId": timesheetId},
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  // ===============================
  // manager
  Future<ApiResult<List<ManagerTimeSheetModel?>>> getManagerTimeSheet({
    int? managerId,
  }) async {
    return PubApiFun.callApi<List<ManagerTimeSheetModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.managerTimeSheet,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        // parameters: {"userId": userId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => ManagerTimeSheetModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<bool>> managerUpdate({
    int? requestId,
    int? employeeId,
    String? statusType,
    double? managerhuors,
    String? managerComment,
  }) async {
    print('requestId == $requestId');
    print('employeeId == $employeeId');
    print('statusType == $statusType');
    print('managerhuors == $managerhuors');
    print('managerComment == $managerComment');
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.updateData(
        endPointUrl: '/time-sheet/status', //ApiString.managerUpdate,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {
          "requestId": requestId,
          "employeeId": employeeId,
          "statusType": statusType,
          "managerhuors": managerhuors,
          "managerComment": managerComment,
        },
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }
}
