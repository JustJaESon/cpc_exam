import 'package:equatable/equatable.dart';

enum RegisterStep { email, otp, password }

class RegisterState extends Equatable {
  final RegisterStep step;
  final String email;
  final String? emailError;
  final String otp;
  final bool isOtpVerified;

  final String password;
  final String? passwordError;
  final bool isPasswordVisible;

  // 4 validation booleans
  final bool isMinLengthValid;
  final bool hasCapitalLetter;
  final bool hasNumber;
  final bool hasValidCharacters;

  final bool canProceed;

  const RegisterState({
    this.step = RegisterStep.email,
    this.email = '',
    this.emailError,
    this.otp = '',
    this.isOtpVerified = false,
    this.password = '',
    this.passwordError,
    this.isPasswordVisible = false,
    this.isMinLengthValid = false,
    this.hasCapitalLetter = false,
    this.hasNumber = false,
    this.hasValidCharacters = false,
    this.canProceed = false,
  });

  RegisterState copyWith({
    RegisterStep? step,
    String? email,
    String? emailError,
    String? otp,
    bool? isOtpVerified,
    String? password,
    String? passwordError,
    bool? isPasswordVisible,
    bool? isMinLengthValid,
    bool? hasCapitalLetter,
    bool? hasNumber,
    bool? hasValidCharacters,
    bool? canProceed,
  }) {
    return RegisterState(
      step: step ?? this.step,
      email: email ?? this.email,
      emailError: emailError,
      otp: otp ?? this.otp,
      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      password: password ?? this.password,
      passwordError: passwordError,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isMinLengthValid: isMinLengthValid ?? this.isMinLengthValid,
      hasCapitalLetter: hasCapitalLetter ?? this.hasCapitalLetter,
      hasNumber: hasNumber ?? this.hasNumber,
      hasValidCharacters: hasValidCharacters ?? this.hasValidCharacters,
      canProceed: canProceed ?? this.canProceed,
    );
  }

  @override
  List<Object?> get props => [
        step,
        email,
        emailError,
        otp,
        isOtpVerified,
        password,
        passwordError,
        isPasswordVisible,
        isMinLengthValid,
        hasCapitalLetter,
        hasNumber,
        hasValidCharacters,
        canProceed,
      ];
}
