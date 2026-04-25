import 'dart:io';

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/user/user_model.dart';
import '../../public/shared/enum.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(RequestStatus.initial) RequestStatus loginStatus,

    // ========================================
    // 🔹 بيانات النماذج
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
  }) = _AuthState;

  const AuthState._(); // needed for getters
}

// ==========================================
// 🔹 Extension للوصول السهل للقيم من أي حالة
extension AuthStateX on AuthState {
  bool get loginLoading => loginStatus == RequestStatus.loading;
  bool get hasError => error?.isNotEmpty == true;
}
