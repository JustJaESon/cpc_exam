class OtpState {
  final String? otp;
  final int secondsRemaining;
  final bool canResend;

  OtpState({
    this.otp,
    required this.secondsRemaining,
    required this.canResend,
  });

  OtpState copyWith({
    String? otp,
    int? secondsRemaining,
    bool? canResend,
  }) {
    return OtpState(
      otp: otp ?? this.otp,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      canResend: canResend ?? this.canResend,
    );
  }
}
