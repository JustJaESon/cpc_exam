import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

import '../../cubit/otp_cubit/otp_cubit.dart';
import '../../cubit/register_cubit/register_cubit.dart';

class OtpInputWidget extends StatelessWidget {
  final PinTheme defaultPinTheme;
  const OtpInputWidget({super.key, required this.defaultPinTheme});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 6,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Enter OTP",
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: .6),
              ),
        ),
        Pinput(
          length: 6,
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: defaultPinTheme.copyDecorationWith(
            border: Border.all(
              color:
                  Theme.of(context).colorScheme.primary.withValues(alpha: .5),
              width: 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          errorPinTheme: defaultPinTheme.copyDecorationWith(
            color: Theme.of(context).colorScheme.error.withAlpha(30),
            border: Border.all(
              color: Theme.of(context).colorScheme.error,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          onChanged: (value) {
            context.read<RegisterCubit>().otpChanged(value);
            context.read<OtpCubit>().updateOtp(value);
          },
        ),
      ],
    );
  }
}
