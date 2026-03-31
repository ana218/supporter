import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user/user_model.dart';
import '../shared/strings.dart';

class SharedPrefsHelper {
  final SharedPreferences sharedPreferences;
  SharedPrefsHelper({required this.sharedPreferences});

  //------------------
  String? getString(String stringKey) => sharedPreferences.getString(stringKey);

  void setString(String key, String value) =>
      sharedPreferences.setString(key, value);

  //------------------
  bool? getBool(String stringKey) => sharedPreferences.getBool(stringKey);

  void setBool(String key, bool value) => sharedPreferences.setBool(key, value);

  //------------------
  int? getInt(String stringKey) => sharedPreferences.getInt(stringKey);

  void setInt(String key, int value) => sharedPreferences.setInt(key, value);

  //------------------

  Future<bool> setShowOnBoarding(bool value) async =>
      await sharedPreferences.setBool(Strings.onBoarding, value);

  bool get showOnBoarding =>
      sharedPreferences.getBool(Strings.onBoarding) ?? true;

  //=========================================

  Future<bool> setUserModel({required UserModel userModel}) async {
    final userJsonString = jsonEncode(userModel);
    final results = await Future.wait<bool>([
      sharedPreferences.setString(Strings.cachingUserModel, userJsonString),
    ]);
    return !(results.any((element) => element == false));
  }

  UserModel? getUserModel() {
    final userString = sharedPreferences.getString(Strings.cachingUserModel);
    if (userString != null) {
      return UserModel.fromJson(jsonDecode(userString));
    } else {
      return null;
    }
  }

  //=========================================

  // Future<bool> setNotificationModel(
  //     {required List<NotificationModel?>? model}) async {
  //   final modelJsonString = jsonEncode(model);
  //   final results = await Future.wait<bool>([
  //     sharedPreferences.setString(Strings.notificationModel, modelJsonString),
  //   ]);
  //   return !(results.any((element) => element == false));
  // }

  // List<NotificationModel?> getNotificationModel() {
  //   final modelString =
  //       sharedPreferences.getString(Strings.notificationModel);
  //   if (modelString != null) {
  //     List<dynamic> notificationList = jsonDecode(modelString);
  //     return notificationList
  //         .map((e) => NotificationModel.fromJson(e))
  //         .toList();
  //   } else {
  //     return [];
  //   }
  // }

  //=========================================

  Future<bool> removeString(String key) async =>
      await sharedPreferences.remove(key);

  Future<bool> removeUserData() async {
    final results = await Future.wait<bool>([
      sharedPreferences.remove(Strings.cachingUserModel),
    ]);
    return !(results.any((element) => element == false));
  }

  Future<bool> removeModel(String key) async {
    final results = await Future.wait<bool>([sharedPreferences.remove(key)]);
    return !(results.any((element) => element == false));
  }
}
