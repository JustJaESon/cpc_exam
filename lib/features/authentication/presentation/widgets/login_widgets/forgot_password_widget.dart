import 'package:flutter/material.dart';

class ForgotPasswordWidget extends StatelessWidget {
  const ForgotPasswordWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          splashFactory: NoSplash.splashFactory,
          overlayColor: Colors.transparent,
        ),
        onPressed: () {},
        child: Text(
          "Forgot password?",
          style: Theme.of(context).textTheme.titleSmall!.copyWith(
              decoration: TextDecoration.underline,
              color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }
}
