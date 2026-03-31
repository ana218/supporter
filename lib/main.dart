import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'public/helpers/init_getit.dart' as di;
import 'public/helpers/dio_helper.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  await DioHelper().init();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      startLocale: const Locale('en'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      path: 'assets/localization',
      fallbackLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}
