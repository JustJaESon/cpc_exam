import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/register_usecase.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUsecase registerUsecase;

  RegisterCubit(this.registerUsecase) : super(const RegisterState());

  void emailChanged(String value) {
    final regex = RegExp(r"^[^@]+@[^@]+\.[^@]+");
    String? error;
    if (value.isEmpty || !regex.hasMatch(value)) {
      error = "Enter a valid email";
    }

    emit(state.copyWith(
      email: value,
      emailError: error,
      canProceed: error == null && value.isNotEmpty,
    ));
  }

  void otpChanged(String value) {
    final isValid = value.length == 6;
    emit(state.copyWith(
      otp: value,
      canProceed: isValid,
    ));
  }

  void passwordChanged(String value) {
    final validation = _validatePassword(value);

    emit(state.copyWith(
      password: value,
      passwordError: validation['error'],
      isMinLengthValid: validation['isMinLengthValid'],
      hasCapitalLetter: validation['hasCapitalLetter'],
      hasNumber: validation['hasNumber'],
      hasValidCharacters: validation['hasValidChars'],
      canProceed: validation['canProceed'],
    ));
  }

  void togglePasswordVisibility() {
    final validation = _validatePassword(state.password);

    emit(state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
      passwordError: validation['error'],
      isMinLengthValid: validation['isMinLengthValid'],
      hasCapitalLetter: validation['hasCapitalLetter'],
      hasNumber: validation['hasNumber'],
      hasValidCharacters: validation['hasValidChars'],
      canProceed: validation['canProceed'],
    ));
  }

  Map<String, dynamic> _validatePassword(String value) {
    final isMinLength = value.length >= 8;
    final hasCapital = RegExp(r'[A-Z]').hasMatch(value);
    final hasNumber = RegExp(r'[0-9]').hasMatch(value);
    final hasValidChars = RegExp(r'^[a-zA-Z0-9!@#\$&*~]+$').hasMatch(value);

    String? error;
    if (!isMinLength) {
      error = "Minimum 8 characters";
    } else if (!hasCapital) {
      error = "At least 1 capital letter";
    } else if (!hasNumber) {
      error = "At least 1 number";
    } else if (!hasValidChars) {
      error = "Invalid characters used";
    } else {
      error = null;
    }

    final canProceed = isMinLength && hasCapital && hasNumber && hasValidChars;

    return {
      'error': error,
      'isMinLengthValid': isMinLength,
      'hasCapitalLetter': hasCapital,
      'hasNumber': hasNumber,
      'hasValidChars': hasValidChars,
      'canProceed': canProceed,
    };
  }

  Future<void> registerUser() async {
    if (!state.canProceed ||
        state.passwordError != null ||
        state.emailError != null) {
      return;
    }

    emit(state.copyWith(status: RegisterStatus.loading, registerError: null));

    final result = await registerUsecase.execute(
      email: state.email,
      password: state.password,
    );

    result.fold(
      (failure) {
        emit(state.copyWith(
          status: RegisterStatus.failure,
          registerError: failure.message,
        ));
      },
      (token) {
        emit(state.copyWith(
          status: RegisterStatus.success,
          registerError: null,
        ));
      },
    );
  }

  void nextStep() {
    if (state.step == RegisterStep.email &&
        state.emailError == null &&
        state.email.isNotEmpty) {
      emit(state.copyWith(step: RegisterStep.otp, canProceed: false));
    } else if (state.step == RegisterStep.otp && state.otp.length == 6) {
      emit(state.copyWith(step: RegisterStep.password, canProceed: false));
    }
  }

  void previousStep() {
    if (state.step == RegisterStep.otp) {
      emit(state.copyWith(
          step: RegisterStep.email, canProceed: state.emailError == null));
    } else if (state.step == RegisterStep.password) {
      emit(state.copyWith(
          step: RegisterStep.otp, canProceed: state.otp.length == 6));
    }
  }
}
