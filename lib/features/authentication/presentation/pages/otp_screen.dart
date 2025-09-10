import 'package:cpc_exam/features/authentication/presentation/cubit/otp_cubit/otp_cubit.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/otp_cubit/otp_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

import '../widgets/otp_widgets/instruction_text_widget.dart';
import '../widgets/otp_widgets/otp_button_widget.dart';
import '../widgets/otp_widgets/otp_input_widget.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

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
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .3),
        ),
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
    );

    return BlocProvider(
      create: (_) => OtpCubit(),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            "OTP",
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const InstructionTextWidget(),
              BlocBuilder<OtpCubit, OtpState>(
                builder: (context, state) {
                  final isEnabled = state.otp != null && state.otp!.length == 6;
                  return Column(
                    spacing: 24,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      OtpInputWidget(defaultPinTheme: defaultPinTheme),
                      OtpButtonWidget(
                        isEnabled: isEnabled,
                        state: state,
                        func: () {
                          final isValid =
                              context.read<OtpCubit>().validateOtp(state.otp!);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  isValid ? "OTP Verified ✅" : "Invalid OTP ❌"),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
