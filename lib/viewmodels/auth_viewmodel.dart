import 'package:flutter_riverpod/legacy.dart';
import 'package:nxl_task/models/user_model.dart';
import 'package:nxl_task/services/firebase_authservice.dart';


class AuthState {
  final bool isLoading;
  final String? error;
  final UserModel? user;

  AuthState({
    this.isLoading = false,
    this.error,
    this.user,
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    UserModel? user,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      user: user ?? this.user,
    );
  }
}




class AuthViewModel extends StateNotifier<AuthState> {
  final FirebaseAuthService _service;

  AuthViewModel(this._service)
      : super(
          AuthState(
            user: _service.currentUser != null
                ? UserModel.fromFirebaseUser(_service.currentUser!)
                : null,
          ),
        );

  Future<void> login(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final user = await _service.login(email, password);

      state = AuthState(user: user);
    } catch (e) {
      state = AuthState(
        error: e.toString().replaceAll('Exception: ', ''),
      );
    }
  }

  Future<void> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final user = await _service.register(
        name,
        email,
        password,
      );

      state = AuthState(user: user);
    } catch (e) {
      state = AuthState(
        error: e.toString().replaceAll('Exception: ', ''),
      );
    }
  }

  // void logout() {
  //   _service.logout();
  //   state = AuthState();
  // }
}
