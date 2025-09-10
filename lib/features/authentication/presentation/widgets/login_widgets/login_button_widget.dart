import 'package:flutter/material.dart';

class LoginButtonWidget extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback? onPressed; // <-- add this
  final String text;

  const LoginButtonWidget({
    super.key,
    required this.isEnabled,
    this.onPressed,
    this.text = "Login",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 48,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF0175e4),
            Theme.of(context).colorScheme.primary,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Stack(
        children: [
          if (!isEnabled)
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: Theme.of(context)
                      .colorScheme
                      .surface
                      .withValues(alpha: .7),
                ),
              ),
            ),
          Positioned.fill(
            child: TextButton(
              onPressed: isEnabled ? onPressed : null,
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              child: Text(
                text,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.surface,
                    ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
