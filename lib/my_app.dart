import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/auth/auth_cubit.dart';
import 'cubit/auth/auth_state.dart';
import 'cubit/financial/financial_cubit.dart';
import 'cubit/nav_bar/bottom_navigation_bar_cubit.dart';
import 'cubit/vibes/vibes_cubit.dart';
import 'public/helpers/init_getit.dart';
import 'public/routes/app_route_observer.dart';
import 'public/routes/route_aware_bloc_provider.dart';
import 'public/routes/routes.dart';
import 'public/shared/strings.dart';
import 'public/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // auth
        BlocProvider(create: (context) => getIt<BottomNavBarCubit>()),
        RouteAwareBlocProvider(create: (_) => getIt<AuthCubit>()),

        RouteAwareBlocProvider(create: (_) => getIt<FinancialCubit>()),
        BlocProvider(create: (_) => getIt<VibesCubit>()),
      ],
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {},
        builder: (context, state) {
          return MaterialApp(
            navigatorObservers: [AppRouteObserver.instance],
            navigatorKey: Strings.navigatorKey,
            scaffoldMessengerKey: Strings.messengerKey,
            initialRoute: AppRoutes.home,
            // routes: AppRoutes.routes,
            routes: AppRoutes.routes.map(
              (key, value) => MapEntry(key, (context) => value(context, null)),
            ),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            darkTheme: darkTheme,
            theme: lightTheme,
            themeMode: Strings.darkMode ? ThemeMode.dark : ThemeMode.light,
          );
        },
      ),
    );
  }
}
