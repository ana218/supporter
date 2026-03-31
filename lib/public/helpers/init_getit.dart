import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../cubit/activity/activity_cubit.dart';
import '../../cubit/auth/auth_cubit.dart';
import '../../cubit/kpis/kpis_cubit.dart';
import '../../cubit/meeting/meeting_cubit.dart';
import '../../cubit/nav_bar/bottom_navigation_bar_cubit.dart';
import '../../cubit/profile/profile_cubit.dart';
import '../../cubit/public/public_cubit.dart';
import '../../cubit/time sheet/time_sheet_cubit.dart';
import '../../models/user/user_model.dart';
import '../shared/strings.dart';
import 'shared_prefs_helper.dart';

final getIt = GetIt.instance;
final sharedPref = getIt<SharedPrefsHelper>();

Future<void> init() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
  getIt.registerLazySingleton<SharedPrefsHelper>(
    () => SharedPrefsHelper(sharedPreferences: sharedPreferences),
  );

  getIt.registerLazySingleton<Strings>(() => Strings());
  getIt.registerLazySingleton<UserModel>(() => UserModel());
  getIt.registerLazySingleton<BottomNavBarCubit>(() => BottomNavBarCubit());
  getIt.registerLazySingleton<AuthCubit>(() => AuthCubit());

  getIt.registerLazySingleton<PublicCubit>(() => PublicCubit());

  getIt.registerLazySingleton<ActivityCubit>(
    () => ActivityCubit(getIt<PublicCubit>()),
  );

  getIt.registerLazySingleton<ProfileCubit>(() => ProfileCubit());

  getIt.registerLazySingleton<MeetingCubit>(() => MeetingCubit());
  getIt.registerLazySingleton<TimeSheetCubit>(() => TimeSheetCubit());
  getIt.registerLazySingleton<KpisCubit>(() => KpisCubit());
}
