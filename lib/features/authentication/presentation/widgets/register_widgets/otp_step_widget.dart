import 'package:cpc_exam/features/authentication/presentation/cubit/otp_cubit/otp_cubit.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/otp_cubit/otp_state.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/register_cubit/register_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

import '../otp_widgets/instruction_text_widget.dart';
import '../otp_widgets/otp_button_widget.dart';
import '../otp_widgets/otp_input_widget.dart';

class OtpStepWidget extends StatelessWidget {
  const OtpStepWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: Theme.of(context).colorScheme.onSurface.withAlpha(77),
        ),
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: BlocBuilder<OtpCubit, OtpState>(
        builder: (context, otpState) {
          final isEnabled = (otpState.otp ?? '').length == 6;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const InstructionTextWidget(),
              const SizedBox(height: 24),
              OtpInputWidget(
                defaultPinTheme: defaultPinTheme,
              ),
              const SizedBox(height: 24),
              OtpButtonWidget(
                isEnabled: isEnabled,
                state: otpState,
                func: () {
                  context.read<RegisterCubit>().nextStep();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
