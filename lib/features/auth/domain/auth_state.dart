class AuthState {
  const AuthState({
    required this.isAuthenticated,
    this.username,
  });

  final bool isAuthenticated;
  final String? username;

  AuthState copyWith({
    bool? isAuthenticated,
    String? username,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      username: username ?? this.username,
    );
  }
}
