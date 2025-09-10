import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  Timer? _timer;

  OtpCubit()
      : super(OtpState(otp: null, secondsRemaining: 300, canResend: false)) {
    _startTimer();
  }

  void updateOtp(String value) {
    emit(state.copyWith(otp: value));
  }

  bool validateOtp(String otp) {
    return otp == "333333";
  }

  void _startTimer() {
    _timer?.cancel();
    emit(state.copyWith(secondsRemaining: 300, canResend: false));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondsRemaining > 0) {
        emit(state.copyWith(secondsRemaining: state.secondsRemaining - 1));
      } else {
        emit(state.copyWith(canResend: true));
        _timer?.cancel();
      }
    });
  }

  void resendOtp() {
    if (state.canResend) {
      emit(state.copyWith(otp: null, secondsRemaining: 300, canResend: false));
      _startTimer();
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
