import 'package:fazi_fragrances_admin_panel/features/auth/domain/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState(isAuthenticated: false);

  bool signIn({
    required String username,
    required String password,
  }) {
    if (username.trim().isEmpty || password.trim().isEmpty) {
      return false;
    }

    state = AuthState(
      isAuthenticated: true,
      username: username.trim(),
    );
    return true;
  }

  void signOut() {
    state = const AuthState(isAuthenticated: false);
  }
}
