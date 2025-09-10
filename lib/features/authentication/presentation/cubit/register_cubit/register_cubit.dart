import 'package:flutter_bloc/flutter_bloc.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(const RegisterState());

  // Email handling
  void emailChanged(String value) {
    final regex = RegExp(r"^[^@]+@[^@]+\.[^@]+");
    String? error;
    if (value.isEmpty || !regex.hasMatch(value)) {
      error = "Ensure that you're entering the correct email";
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
      isOtpVerified: isValid,
      canProceed: isValid,
    ));
  }

  void verifyOtp() {
    final isValid = state.otp.length == 6 && state.otp == "333333";
    emit(state.copyWith(
      isOtpVerified: isValid,
      canProceed: isValid,
    ));
  }

  void passwordChanged(String value) {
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

    emit(state.copyWith(
      password: value,
      passwordError: error,
      isMinLengthValid: isMinLength,
      hasCapitalLetter: hasCapital,
      hasNumber: hasNumber,
      hasValidCharacters: hasValidChars,
      canProceed: isMinLength && hasCapital && hasNumber && hasValidChars,
    ));
  }

  void togglePasswordVisibility() {
    final value = state.password;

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

    emit(state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
      passwordError: error,
      isMinLengthValid: isMinLength,
      hasCapitalLetter: hasCapital,
      hasNumber: hasNumber,
      hasValidCharacters: hasValidChars,
      canProceed: isMinLength && hasCapital && hasNumber && hasValidChars,
    ));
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
      emit(state.copyWith(step: RegisterStep.email));
    } else if (state.step == RegisterStep.password) {
      emit(state.copyWith(step: RegisterStep.otp));
    }
  }
}
