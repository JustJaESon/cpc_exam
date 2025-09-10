class LoginState {
  final String email;
  final String password;
  final bool isPasswordVisible;
  final String? emailError;
  final String? passwordError;
  final bool hasAgreed;

  const LoginState({
    this.email = '',
    this.password = '',
    this.isPasswordVisible = true,
    this.emailError,
    this.passwordError,
    this.hasAgreed = false,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isPasswordVisible,
    Object? emailError = _noChange,
    Object? passwordError = _noChange,
    bool? hasAgreed,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      emailError:
          emailError == _noChange ? this.emailError : emailError as String?,
      passwordError: passwordError == _noChange
          ? this.passwordError
          : passwordError as String?,
      hasAgreed: hasAgreed ?? this.hasAgreed,
    );
  }

  static const _noChange = Object();

  bool get canLogin {
    return emailError == null &&
        passwordError == null &&
        hasAgreed &&
        email.isNotEmpty &&
        password.isNotEmpty;
  }
}
