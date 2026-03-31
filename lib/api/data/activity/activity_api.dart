import '../../../models/activities/activity/activity_model.dart';
import '../../../models/activities/comments/comments_model.dart';
import '../../../models/activities/design/design_model.dart';
import '../../../models/activities/qc ticket/qc_ticket_model.dart';
import '../../../models/activities/requirement/requirement_ticket_model.dart';
import '../../../public/helpers/dio_helper.dart';
import '../../../public/shared/strings.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class ActivityApi {
  Future<ApiResult<List<ActivityModel?>>> getActivityList({
    int? userId,
    int? activityId,
    String? userName,
  }) async {
    return PubApiFun.callApi<List<ActivityModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.getActivityList,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {
          "userId": userId,
          "activityId": activityId,
          "userName": userName,
          // "projectType": projectType,
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => ActivityModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<ActivityDesignModel?>> getActivityDesign({
    int? designId,
  }) async {
    return PubApiFun.callApi<ActivityDesignModel?>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.getActivityDesign,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"designId": designId},
      ),
      returnJson: (json) => ActivityDesignModel.fromJson((json as List).first),
    );
  }

  Future<ApiResult<QcTicketModel?>> getQcTicket({int? qcTicketId}) async {
    return PubApiFun.callApi<QcTicketModel?>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.getQcTicket,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"qcTicketId": qcTicketId},
      ),
      returnJson: (json) => QcTicketModel.fromJson((json as List).first),
    );
  }

  Future<ApiResult<RequirementTicketModel?>> getRequirementTicket({
    int? reqId,
  }) async {
    return PubApiFun.callApi<RequirementTicketModel?>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.getRequirementTicket,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"reqId": reqId},
      ),
      returnJson: (json) =>
          RequirementTicketModel.fromJson((json as List).first),
    );
  }

  Future<ApiResult<List<CommentsModel?>>> getActivityComments({
    int? activityId,
  }) async {
    return PubApiFun.callApi<List<CommentsModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.getActivityComments,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"activityId": activityId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => CommentsModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<bool>> addActivityComment({int? id, String? comment}) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.addActivityComment,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {"id": id, "comment": comment},
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> addQcComment({int? ticketId, String? comment}) async {
    print('ticketId == $ticketId');
    print('comment == $comment');
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.addQcComment,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {"qcTicketId": ticketId, "comment": comment},
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> addActivity({
    int? taskType,
    String? activityTypeCode,
    String? subject,
    List<int?>? assignees,
    String? dueDate,
    double? expectedEffortDays,
    String? notes,
    String? status,
    String? initiativeType,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.addActivity,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {
          'taskType': taskType,
          'activityTypeCode': activityTypeCode,
          'subject': subject,
          'assignees': assignees,
          'dueDate': dueDate,
          'expectedEffortDays': expectedEffortDays,
          'notes': notes,
          'status': status,
          'initiativeType': initiativeType,
        },
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> updateStatus({
    int? activityId,
    String? status,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.updateData(
        endPointUrl: ApiString.updateStatus,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {'activityId': activityId, 'status': status},
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> updateQcStatus({
    int? qcTicketId,
    int? statusId,
  }) async {
    print('qcTicketId == $qcTicketId');
    print('statusId == $statusId');
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.updateData(
        endPointUrl: ApiString.updateQCStatus,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {'qcTicketId': qcTicketId, 'statusId': statusId},
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }
}
