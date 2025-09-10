import 'package:flutter/material.dart';

class SignInSignUpWidget extends StatelessWidget {
  final String text;
  final String buttonText;
  final VoidCallback func;
  const SignInSignUpWidget({
    super.key,
    required this.text,
    required this.buttonText,
    required this.func,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 4,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.titleSmall!.copyWith(
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: .5),
              ),
        ),
        TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            splashFactory: NoSplash.splashFactory,
            overlayColor: Colors.transparent,
          ),
          onPressed: func,
          child: Text(
            buttonText,
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
                decoration: TextDecoration.underline,
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
