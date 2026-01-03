import 'package:flutter_riverpod/legacy.dart';
import 'package:nxl_task/services/firebase_authservice.dart';
import 'package:nxl_task/viewmodels/auth_viewmodel.dart';

final authProvider =
    StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  return AuthViewModel(FirebaseAuthService());
});
