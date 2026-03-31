import 'dart:convert';
import 'dart:math';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:intl/intl.dart';

import '../helpers/init_getit.dart';

class PubFun {
  // Auth
  // get device id
  static Future<String?> getDeviceId() async {
    var deviceInfo = DeviceInfoPlugin();
    if (Device.get().isIos) {
      var iosDeviceInfo = await deviceInfo.iosInfo;
      print("iosDeviceInfo == ${iosDeviceInfo.identifierForVendor}");
      return iosDeviceInfo.identifierForVendor; // unique ID on iOS
      // } else if (Device.get().isAndroid) {
    } else {
      var androidDeviceInfo = await deviceInfo.androidInfo;
      print("androidDeviceId == ${androidDeviceInfo.id}");
      return androidDeviceInfo.id; // unique ID on Android
    }
  }

  // remember Me
  static void rememberMe({
    required bool saveUser,
    String? email,
    String? password,
  }) {
    sharedPref.setBool("saveUser", saveUser);
    sharedPref.setString("email", saveUser ? email ?? '' : '');
    sharedPref.setString("password", saveUser ? password ?? '' : '');
  }

  // ===============================

  static String capitalFirstLetter(String? text) {
    if (text == null || text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1);
  }

  static String formatMoney(String value, String currency) {
    final number = double.tryParse(value) ?? 0;
    // هنا نضيف مسافة بين الرقم والعملة
    final formatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: currency,
      customPattern: '#,##0.00 ¤',
      // ¤ = رمز العملة، بعد الرقم بمسافة
    );
    return formatter.format(number);
  }

  static String formatNumber(dynamic value) {
    final number = num.tryParse(value.toString()) ?? 0;
    // print(number); // $123,456,789.00
    return NumberFormat.decimalPattern().format(number);
  }

  static void printJson(Object object) {
    var json = const JsonEncoder.withIndent('  ').convert(object);
    debugPrint(json);
  }

  static Color getRandomColor() {
    final random = Random();

    return HSLColor.fromAHSL(
      1,
      random.nextDouble() * 360,
      0.3 + random.nextDouble() * 0.7, // Saturation منخفض
      0.3 + random.nextDouble() * 0.2, // Lightness أعلى
    ).toColor();
  }

  static bool isNotEmptyDynamic(dynamic value) {
    if (value == null) return false;

    if (value is String) {
      return value.trim().isNotEmpty;
    }

    if (value is List || value is Map || value is Set) {
      return value.isNotEmpty;
    }

    // لو رقم أو boolean أو أي نوع تاني، اعتبره مش فاضي طالما مش null
    return true;
  }
}
