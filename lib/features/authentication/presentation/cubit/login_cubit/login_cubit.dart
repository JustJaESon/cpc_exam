import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void emailChanged(String value) {
    emit(state.copyWith(
      email: value,
      emailError: _validateEmail(value),
      passwordError: state.passwordError,
    ));
  }

  void passwordChanged(String value) {
    emit(
      state.copyWith(
        password: value,
        passwordError: _validatePassword(value),
        emailError: state.emailError,
      ),
    );
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));
  }

  String? _validateEmail(String email) {
    if (email.isEmpty) return "Ensure that you're entering the correct email";
    final regex = RegExp(r"^[^@]+@[^@]+\.[^@]+");
    if (!regex.hasMatch(email))
      return "Ensure that you're entering the correct email";
    return null;
  }

  String? _validatePassword(String password) {
    if (password.isEmpty) return "Ensure that you're entering the password";
    if (password.length < 6) return "Password must be at least 6 characters";
    return null;
  }

  bool validateForm() {
    final emailError = _validateEmail(state.email);
    final passwordError = _validatePassword(state.password);

    emit(state.copyWith(emailError: emailError, passwordError: passwordError));
    return emailError == null && passwordError == null;
  }

  void toggleAgreement(bool value) {
    emit(state.copyWith(hasAgreed: value));
  }
}
