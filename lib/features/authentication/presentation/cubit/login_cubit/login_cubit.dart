import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../components/core/error/failure.dart';
import '../../../../homescreen/presentation/pages/home_screen.dart';
import '../../../domain/usecases/login_usecase.dart';
import 'login_state.dart';

import 'package:dartz/dartz.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUsecase loginUsecase;

  LoginCubit(this.loginUsecase) : super(const LoginState());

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
    if (password.length < 8) return "Password must be at least 8 characters";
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

  Future<void> login(BuildContext context) async {
    if (!validateForm()) return;

    emit(state.copyWith(status: LoginStatus.loading));

    final Either<Failure, String> result = await loginUsecase.execute(
      email: state.email,
      password: state.password,
    );

    result.fold(
      (failure) {
        emit(state.copyWith(
          status: LoginStatus.failure,
          loginError: failure.message,
        ));

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(failure.message),
            backgroundColor: Colors.red,
          ),
        );
      },
      (token) async {
        emit(state.copyWith(status: LoginStatus.success));
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text("Login Successful"),
            content: const Text("You have logged in successfully."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("OK"),
              ),
            ],
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      },
    );
  }
}
