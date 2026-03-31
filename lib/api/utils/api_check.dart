import 'dart:io';

import 'package:dio/dio.dart';

import '../../public/shared/messages.dart';
import '../../public/shared/publice_fun.dart';
import 'api_result_model/api_result.dart';
import 'api_result_model/api_result_model.dart';

class PubApiFun {
  static Future<bool> internet() async {
    try {
      // final internet = await InternetAddress.lookup('172.31.222.19');
      final internet = await InternetAddress.lookup('google.com');
      return internet.isNotEmpty && internet[0].rawAddress.isNotEmpty
          ? true
          : false;
    } on SocketException catch (_) {
      return false;
    }
  }

  static ApiResultModel resModel(
    Response<dynamic> response, {
    String? data,
    String? status,
    String? error,
  }) {
    ApiResultModel aPIModel = ApiResultModel(
      statusCode: response.statusCode,
      data: data == null ? response.data : response.data[data],
      status: status != null
          ? int.tryParse(response.data[status]) ?? response.data[status]
          : null,
      error: error != null ? response.data[error] : null,
    );

    return aPIModel;
  }

  static Future<ApiResultModel> useCases(
    Response<dynamic> response, {
    String? data,
    String? status,
    String? error,
    required bool readLocalMessage,
  }) async {
    final aPIModel = resModel(
      response,
      data: data,
      status: status,
      error: error,
    );
    final errorMessages = {
      201: Messages.errorRegister,
      401: Messages.error401,
      422: Messages.error422,
      404: Messages.error404,
      405: Messages.error405,
      500: Messages.error500,
    };

    print("aPIModel.status == ${aPIModel.status}");
    print("aPIModel.data isEmpty == ${aPIModel.data.isEmpty}");
    print("aPIModel.error == ${aPIModel.error}");
    print("aPIModel.status == ${aPIModel.status}");
    print("aPIModel.msg == ${aPIModel.msg}");
    print(
      "errorMessages[aPIModel.status] == ${errorMessages[aPIModel.status]}",
    );
    try {
      if (aPIModel.status == 200 && aPIModel.data != null) {
        return aPIModel;
      }
      final message = readLocalMessage
          ? errorMessages[aPIModel.status] ??
                aPIModel.error ??
                Messages.apiError
          : aPIModel.error ??
                errorMessages[aPIModel.status] ??
                Messages.apiError;

      return ApiResultModel(
        status: aPIModel.status,
        statusCode: aPIModel.statusCode,
        error: message,
      );
    } catch (e) {
      PubFun.printJson('catch check api == $e');
      return ApiResultModel(
        status: aPIModel.status,
        statusCode: aPIModel.statusCode,
        error: Messages.apiError,
      );
    }
  }

  static Future<ApiResult<T>> callApi<T>({
    required Future<Response> Function() request,
    String? dataKey,
    String? statusKey,
    String? errorKey,
    bool readLocalMessage = false,
    bool hasCheckKey = true,
    T Function(dynamic)? returnJson, // بدل Map<String, dynamic>
    bool Function(ApiResultModel)? successCondition,
  }) async {
    try {
      if (!await PubApiFun.internet()) {
        return ApiResult.error(Messages.internetError);
      }

      final response = await request();
      print('response == ${response.requestOptions.path}');
      print('response == $response');
      print('response == ${response.statusCode}');

      final ApiResultModel result = await PubApiFun.useCases(
        response,
        data: hasCheckKey ? dataKey ?? 'data' : null,
        status: hasCheckKey ? statusKey ?? "status" : null,
        error: hasCheckKey ? errorKey ?? "message" : null,
        readLocalMessage: readLocalMessage,
      );

      if ((successCondition != null && successCondition(result)) ||
          ((result.statusCode == Messages.status200 ||
                  result.statusCode == 201) &&
              result.status == Messages.status200)) {
        if (returnJson != null) {
          print('2 =============');
          try {
            if (PubFun.isNotEmptyDynamic(result.data)) {
              // نحاول نعمل parsing للموديل
              return ApiResult.success(returnJson(result.data));
            } else {
              return ApiResult.error(Messages.noDateFound);
            }
          } catch (e, stack) {
            // ناخد أول سطر بس من الـ stack
            final stackFirstLine = stack.toString().split('\n').first;
            print('Model Parsing Error = $e');
            print('At = $stackFirstLine');

            return ApiResult.error(Messages.modelError);
          }
        } else if (returnJson == null && T == bool) {
          print('3 =============');
          return ApiResult.success(true as T);
        }
      }
      print('4 =============');
      return ApiResult.error(result.error ?? '');
    } catch (error) {
      print('5 =============');
      return ApiResult.error(Messages.apiError);
    }
  }
}
