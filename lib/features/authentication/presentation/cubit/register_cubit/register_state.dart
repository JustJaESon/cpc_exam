import 'package:equatable/equatable.dart';

enum RegisterStep { email, otp, password }

enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  final RegisterStep step;
  final String email;
  final String? emailError;
  final String otp;

  final String password;
  final String? passwordError;
  final bool isPasswordVisible;

  final bool isMinLengthValid;
  final bool hasCapitalLetter;
  final bool hasNumber;
  final bool hasValidCharacters;

  final bool canProceed;

  final RegisterStatus status;
  final String? registerError;

  const RegisterState({
    this.step = RegisterStep.email,
    this.email = '',
    this.emailError,
    this.otp = '',
    this.password = '',
    this.passwordError,
    this.isPasswordVisible = false,
    this.isMinLengthValid = false,
    this.hasCapitalLetter = false,
    this.hasNumber = false,
    this.hasValidCharacters = false,
    this.canProceed = false,
    this.status = RegisterStatus.initial,
    this.registerError,
  });

  RegisterState copyWith({
    RegisterStep? step,
    String? email,
    String? emailError,
    String? otp,
    String? password,
    String? passwordError,
    bool? isPasswordVisible,
    bool? isMinLengthValid,
    bool? hasCapitalLetter,
    bool? hasNumber,
    bool? hasValidCharacters,
    bool? canProceed,
    RegisterStatus? status,
    String? registerError,
  }) {
    return RegisterState(
      step: step ?? this.step,
      email: email ?? this.email,
      emailError: emailError,
      otp: otp ?? this.otp,
      password: password ?? this.password,
      passwordError: passwordError,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isMinLengthValid: isMinLengthValid ?? this.isMinLengthValid,
      hasCapitalLetter: hasCapitalLetter ?? this.hasCapitalLetter,
      hasNumber: hasNumber ?? this.hasNumber,
      hasValidCharacters: hasValidCharacters ?? this.hasValidCharacters,
      canProceed: canProceed ?? this.canProceed,
      status: status ?? this.status,
      registerError: registerError,
    );
  }

  @override
  List<Object?> get props => [
        step,
        email,
        emailError,
        otp,
        password,
        passwordError,
        isPasswordVisible,
        isMinLengthValid,
        hasCapitalLetter,
        hasNumber,
        hasValidCharacters,
        canProceed,
        status,
        registerError,
      ];
}
