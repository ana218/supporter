import '../../../models/meeting/agenda/agenda_model.dart';
import '../../../models/meeting/attendance users/attendance_users_model.dart';
import '../../../models/meeting/initiatives/initiatives_model.dart';
import '../../../models/meeting/projects by initiatives/projects_by_initiatives_model.dart';
import '../../../models/meeting/review meeting/review_meeting_model.dart';
import '../../../public/helpers/dio_helper.dart';
import '../../../public/shared/strings.dart';
import '../../utils/api_check.dart';
import '../../utils/api_result_model/api_result.dart';
import '../../utils/api_string.dart';

class MeetingApi {
  Future<ApiResult<List<ReviewMeetingModel?>>> getReviewMeeting() async {
    return PubApiFun.callApi<List<ReviewMeetingModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.meetings,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => ReviewMeetingModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<InitiativesModel?>>> getInitiativesByUser({
    int? userId,
  }) async {
    return PubApiFun.callApi<List<InitiativesModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.initiativesByUser,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"userId": userId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => InitiativesModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<ProjectsByInitiativesModel?>>>
  getProjectsByInitiatives({int? initiativeId}) async {
    return PubApiFun.callApi<List<ProjectsByInitiativesModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.projectsByInitiative,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"initiativeId": initiativeId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json
              .map((e) => ProjectsByInitiativesModel.fromJson(e))
              .toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<AttenUsersModel?>>> getAttenUsers() async {
    return PubApiFun.callApi<List<AttenUsersModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.attendUsers,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => AttenUsersModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<List<AgendaModel?>>> getAgenda({int? meetingId}) async {
    return PubApiFun.callApi<List<AgendaModel?>>(
      request: () => DioHelper.getData(
        endPointUrl: ApiString.agenda,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"meetingId": meetingId},
      ),
      returnJson: (json) {
        if (json is List) {
          return json.map((e) => AgendaModel.fromJson(e)).toList();
        } else {
          return [];
        }
      },
    );
  }

  Future<ApiResult<bool>> addMeeting({
    String? meetingName,
    int? initiativeId,
    int? projectId,
    String? meetingDate,
    int? meetingStatus,
    List<int?>? attendees,
    List<String?>? agenda,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.postData(
        endPointUrl: ApiString.addMeeting,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        body: {
          "meetingName": meetingName,
          "initiativeId": initiativeId,
          "projectId": projectId,
          "meetingDate": meetingDate,
          "meetingStatus": meetingStatus,
          "attendees": attendees,
          "agenda": agenda,
        },
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> updateMeeting({
    int? meetingId,
    String? meetingName,
    int? initiativeId,
    int? projectId,
    String? meetingDate,
    int? meetingStatus,
    List<int?>? attendees,
    List<String?>? agenda,
  }) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.updateData(
        endPointUrl: ApiString.updateMeeting,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"meetingId": meetingId},
        body: {
          "meetingName": meetingName,
          "initiativeId": initiativeId,
          "projectId": projectId,
          "meetingDate": meetingDate,
          "meetingStatus": meetingStatus,
          "attendees": attendees,
          "agenda": agenda,
        },
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }

  Future<ApiResult<bool>> deleteMeeting({int? meetingId}) async {
    return PubApiFun.callApi<bool>(
      request: () => DioHelper.deleteData(
        endPointUrl: ApiString.deleteMeeting,
        headers: {
          "Accept": "application/json",
          "Authorization": 'Bearer ${Strings.userModel?.socToken}',
        },
        parameters: {"meetingId": meetingId},
      ),
      successCondition: (result) =>
          result.statusCode == 200 && result.status == 200,
    );
  }
}
