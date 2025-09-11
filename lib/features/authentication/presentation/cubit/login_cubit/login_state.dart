import 'package:equatable/equatable.dart';

enum LoginStatus { initial, loading, success, failure, invalid }

class LoginState extends Equatable {
  final String email;
  final String password;
  final bool isPasswordVisible;
  final String? emailError;
  final String? passwordError;
  final bool hasAgreed;
  final LoginStatus status;
  final String? loginError;

  const LoginState({
    this.email = '',
    this.password = '',
    this.isPasswordVisible = true,
    this.emailError,
    this.passwordError,
    this.hasAgreed = false,
    this.status = LoginStatus.initial,
    this.loginError,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isPasswordVisible,
    Object? emailError = _noChange,
    Object? passwordError = _noChange,
    bool? hasAgreed,
    LoginStatus? status,
    Object? loginError = _noChange,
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
      status: status ?? this.status,
      loginError:
          loginError == _noChange ? this.loginError : loginError as String?,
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

  @override
  List<Object?> get props => [
        email,
        password,
        isPasswordVisible,
        emailError,
        passwordError,
        hasAgreed,
        status,
        loginError,
      ];
}
