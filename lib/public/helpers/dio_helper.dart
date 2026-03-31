import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../api/utils/api_string.dart';
import '../widgets/const/message_toast.dart';

class DioHelper {
  static late final Dio dio;

  init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiString.apiBaseURL,
        receiveDataWhenStatusError: true,
        headers: {"Accept": "application/json"},
      ),
    );
    _initializeInterceptors();
  }

  _initializeInterceptors() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
        print('connected');
      }
      dio.interceptors.add(
        InterceptorsWrapper(
          onError: (dioError, errorInterceptorHandler) {
            if (dioError.message?.contains("Failed host lookup") ?? true) {
              MessageToast.showSnackbar("please_check_your_internet".tr());
            }
            if (dioError.response?.statusCode != 404) {
              print(
                'dioError.response?.statusCode ${dioError.response?.statusCode}',
              );
              print(
                'Dio Interceptor onError Path: ${dioError.requestOptions.path}',
              );
              print('Dio Interceptor onError Response: ${dioError.response}');
            }
            // MessageToast.showToast(
            //      "${dioError.response?.statusCode} 😢 ");
            return errorInterceptorHandler.next(dioError);
          },
          onRequest: (requestOptions, requestInterceptorHandler) {
            return requestInterceptorHandler.next(requestOptions);
          },
          onResponse: (response, responseInterceptorHandler) {
            return responseInterceptorHandler.next(response);
          },
        ),
      );
    } on SocketException catch (_) {
      return "Check_internet_connection".tr();
    }
  }

  static Future<Response> getData({
    required String endPointUrl,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? parameters,
    dynamic body,
  }) async {
    dio.options.headers = headers ?? {};
    return await dio.get(
      endPointUrl,
      queryParameters: parameters,
      data: body,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
    );
  }

  // static Future<Response> postData({
  //   required String endPointUrl,
  //   Map<String, dynamic>? headers,
  //   dynamic body,
  //   Map<String, dynamic>? parameters,
  // }) async {
  //   dio.options.headers = headers ?? {};
  //   return await dio.post(
  //     endPointUrl,
  //     data: body,
  //     queryParameters: parameters,
  //     options: Options(
  //       followRedirects: false,
  //       validateStatus: (status) => true,
  //     ),
  //   );
  // }

  static Future<Response> postData({
    required String endPointUrl,
    Map<String, dynamic>? headers,
    dynamic body,
    Map<String, dynamic>? parameters,
  }) async {
    dio.options.headers = headers ?? {};

    // 🔍 التحقق هل الـ body يحتوي على MultipartFile
    if (body is Map<String, dynamic> &&
        body.values.any((e) => e is MultipartFile)) {
      body = FormData.fromMap(body);
    }

    return await dio.post(
      endPointUrl,
      data: body,
      queryParameters: parameters,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
    );
  }

  // static Future<Response<dynamic>?> postFileData({
  //   String? baseUrl,
  //   required String reqEndPointUrl,
  //   required Map<String, dynamic> data,
  //   Map<String, dynamic>? headers,
  //   Options? options,
  // }) async {
  //   dio.options.baseUrl = baseUrl ?? Constants.apiBaseURL;
  //   dio.options.headers = headers;
  //   return await dio.post(
  //     reqEndPointUrl,
  //     data: FormData.fromMap(data),
  //     options: Options(
  //       followRedirects: false,
  //       validateStatus: (status) {
  //         return status! < 500;
  //       },
  //     ),
  //   );
  // }

  static Future<Response> updateData({
    required String endPointUrl,
    Map<String, dynamic>? headers,
    dynamic body,
    Map<String, dynamic>? parameters,
  }) async {
    dio.options.headers = headers ?? {};
    return await dio.put(
      endPointUrl,
      data: body,
      queryParameters: parameters,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
    );
  }

  static Future<Response> deleteData({
    required String endPointUrl,
    Map<String, dynamic>? headers,
    dynamic body,
    Map<String, dynamic>? parameters,
  }) async {
    dio.options.headers = headers ?? {};
    return await dio.delete(
      endPointUrl,
      data: body,
      queryParameters: parameters,
      options: Options(
        followRedirects: false,
        validateStatus: (status) => true,
      ),
    );
  }
}
