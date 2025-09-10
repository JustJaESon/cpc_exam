import 'package:flutter/material.dart';

class InstructionTextWidget extends StatelessWidget {
  const InstructionTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Please check your email or message inbox for the OTP. if you don't see it, check your spam or junk folder.",
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.titleSmall!.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: .5)),
    );
  }
}
