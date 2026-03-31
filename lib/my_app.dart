import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/activity/activity_cubit.dart';
import 'cubit/auth/auth_cubit.dart';
import 'cubit/auth/auth_state.dart';
import 'cubit/kpis/kpis_cubit.dart';
import 'cubit/meeting/meeting_cubit.dart';
import 'cubit/nav_bar/bottom_navigation_bar_cubit.dart';
import 'cubit/profile/profile_cubit.dart';
import 'cubit/public/public_cubit.dart';
import 'cubit/time sheet/time_sheet_cubit.dart';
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
        RouteAwareBlocProvider(create: (_) => getIt<PublicCubit>()),
        RouteAwareBlocProvider(create: (_) => getIt<ActivityCubit>()),
        RouteAwareBlocProvider(create: (_) => getIt<ProfileCubit>()),
        RouteAwareBlocProvider(create: (_) => getIt<MeetingCubit>()),
        RouteAwareBlocProvider(create: (_) => getIt<TimeSheetCubit>()),
        RouteAwareBlocProvider(create: (_) => getIt<KpisCubit>()),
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
