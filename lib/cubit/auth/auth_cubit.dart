import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Api/data/auth/auth_Api.dart';
import '../../models/user/user_model.dart';
import '../../public/helpers/init_getit.dart';
import '../../public/routes/app_route_observer.dart';
import '../../public/routes/routes.dart';
import '../../public/shared/enum.dart';
import '../../public/shared/publice_fun.dart';
import '../../public/shared/strings.dart';
import '../../public/widgets/const/message_toast.dart';
import '../../public/widgets/const/navigation.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> with RouteAwareCubit {
  AuthCubit() : super(AuthState());

  final AuthApi authApi = AuthApi();

  // ============================================
  Future<void> login(BuildContext context) async {
    // final email = state.email?.trim() ?? '';
    // final password = state.password?.trim() ?? '';
    // if (email.isEmpty || password.isEmpty) {
    //   MessageToast.showToast(Messages.fillFields);
    //   return;
    // }
    // // ⏳ الحالة: جاري التحميل
    // updateData(loginStatus: RequestStatus.loading);
    // final result = await authApi.login(email: email, password: password);
    // result.when(
    //   error: (error) => errorState(error, isLogin: true),
    //   success: (model) async {
    //     await saveUserModel(model);
    //     PubFun.rememberMe(saveUser: true, email: email, password: password);
    //     updateData(loginStatus: RequestStatus.success, user: model);
    Navigation.pushNamed(context, AppRoutes.navBar);
    //   print("✅ Login done");
    // },
    // );
  }

  void logout(BuildContext context) {
    Strings.setUserModel = null;
    sharedPref.removeUserData();
    Navigation.pushNamed(context, AppRoutes.login);
  }

  // ============================================
  // 🔹 تحديث بيانات النموذج (حقول الفورم)
  void updateData({
    RequestStatus? loginStatus,
    bool resetData = false,
    File? image,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? confirmPass,
    bool? saveUser,
    UserModel? user,
    bool? darkMode,
    String? error,
  }) {
    emit(
      state.copyWith(
        loginStatus: loginStatus ?? state.loginStatus,
        image: resetData ? null : (image ?? state.image),
        name: resetData ? null : (name ?? state.name),
        email: resetData ? null : (name ?? state.name),
        phone: resetData ? null : (name ?? state.name),
        password: resetData ? null : (name ?? state.name),
        confirmPass: resetData ? null : (name ?? state.name),
        saveUser: resetData
            ? false
            : (saveUser ?? state.saveUser ?? sharedPref.getBool("saveUser")),
        user: resetData ? null : (user ?? state.user),
        darkMode: darkMode ?? state.darkMode ?? Strings.darkMode,
        error: error ?? state.error,
      ),
    );
  }

  void errorState(String error, {bool isLogin = false}) {
    PubFun.printJson("❌ Auth Error: $error");
    if (isLogin) {
      updateData(loginStatus: RequestStatus.error, error: error);
    }
    MessageToast.showSnackbar(error, isError: true);
  }

  // ============================================
  @override
  void onPageOpened(String routeName, {Object? args}) {
    print("✅ AuthCubit: $routeName opened");
    if (routeName == AppRoutes.updatePage) {
      updateData(loginStatus: RequestStatus.initial);
    }
  }

  @override
  void onPageClosed(String routeName, {Object? args}) {
    print("❌ AuthCubit: $routeName closed");
  }

  // ============================================
  Future<bool> saveUserModel(UserModel userModel) async {
    Strings.setUserModel = userModel;
    return await sharedPref.setUserModel(userModel: userModel);
  }

  // ============================================
  void themeMode(bool mode) {
    sharedPref.setBool(Strings.darkModePref, Strings.setDarkMode);
    Strings.setDarkMode = mode;
    // مجرد trigger بسيط لإعادة بناء الواجهة
    updateData(darkMode: Strings.darkMode);
  }
}
