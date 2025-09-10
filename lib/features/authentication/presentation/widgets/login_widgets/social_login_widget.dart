import 'package:flutter/material.dart';

class SocialLoginWidget extends StatelessWidget {
  final String logo;
  final String label;
  const SocialLoginWidget({
    super.key,
    required this.logo,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 60,
        decoration: BoxDecoration(
            border: (Border.all(
                width: 1, color: Theme.of(context).colorScheme.primary)),
            borderRadius: BorderRadius.circular(12)),
        child: Row(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(logo),
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            )
          ],
        ),
      ),
    );
  }
}
