import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/otp_cubit/otp_cubit.dart';
import '../../cubit/otp_cubit/otp_state.dart';
import '../login_widgets/login_button_widget.dart';

class OtpButtonWidget extends StatelessWidget {
  final bool isEnabled;
  final OtpState state;
  final VoidCallback func;

  const OtpButtonWidget({
    super.key,
    required this.isEnabled,
    required this.state,
    required this.func,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        Row(
          spacing: 0,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Code is expiring in ",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: .5),
                  ),
            ),
            Text(
              "${state.secondsRemaining}",
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
          ],
        ),

        LoginButtonWidget(
          onPressed: isEnabled ? func : null,
          isEnabled: isEnabled,
          text: "Next",
        ),

        // Resend Code Button
        TextButton(
          onPressed: state.canResend
              ? () => context.read<OtpCubit>().resendOtp()
              : null,
          child: Text(
            "Resend Code",
            style: TextStyle(
              color: state.canResend
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: .5),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
