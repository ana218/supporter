import 'package:flutter/material.dart';

/// Observer يراقب الـ Navigator ويبلغ كل Cubit مسجّل
class AppRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  static final AppRouteObserver instance = AppRouteObserver._internal();
  AppRouteObserver._internal();

  final List<RouteAwareCubit> _subscribers = [];

  /// سجل Cubit ليتابع lifecycle الصفحات
  void registerCubit(RouteAwareCubit cubit) {
    if (!_subscribers.contains(cubit)) {
      _subscribers.add(cubit);
    }
  }

  /// شيل Cubit من المتابعين
  void unregisterCubit(RouteAwareCubit cubit) {
    _subscribers.remove(cubit);
  }

  @override
  void didPush(Route route, Route? previousRoute) {
    super.didPush(route, previousRoute);
    final name = route.settings.name;
    final args = route.settings.arguments;
    if (name != null) {
      for (var sub in List<RouteAwareCubit>.from(_subscribers)) {
        sub.onPageOpened(name, args: args); // دلوقتي Cubit يستقبل arguments
      }
    }
  }

  @override
  void didPop(Route route, Route? previousRoute) {
    super.didPop(route, previousRoute);
    final name = route.settings.name;
    final args = route.settings.arguments;
    if (name != null) {
      for (var sub in List<RouteAwareCubit>.from(_subscribers)) {
        sub.onPageClosed(name, args: args); // دلوقتي Cubit يستقبل arguments
      }
    }
  }
}

/// أي Cubit يطبق ده يقدر يسمع lifecycle للصفحات
mixin RouteAwareCubit {
  /// الصفحة اتفتحت
  void onPageOpened(String routeName, {Object? args});

  /// الصفحة اتقفلت
  void onPageClosed(String routeName, {Object? args});
}
