class ApiResultModel {
  ApiResultModel({
    this.status,
    this.statusCode,
    this.msg,
    this.data,
    this.error,
  });
  int? status;
  int? statusCode;
  String? msg;
  dynamic data;
  dynamic error;
}
