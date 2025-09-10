import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/login_cubit/login_cubit.dart';

class PrivacyPolicyCheckboxWidget extends StatelessWidget {
  final bool hasAgreed;
  const PrivacyPolicyCheckboxWidget({
    super.key,
    required this.hasAgreed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: hasAgreed,
          onChanged: (value) {
            context.read<LoginCubit>().toggleAgreement(value ?? false);
          },
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
          checkColor: Theme.of(context).colorScheme.primary,
          fillColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? Theme.of(context).colorScheme.onSecondary
                : Colors.transparent,
          ),
          side: BorderSide(
            color:
                Theme.of(context).colorScheme.onSurface.withValues(alpha: .5),
            width: 1,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Text.rich(
            TextSpan(
              text: "I have read and agree to the ",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: .5),
                  ),
              children: [
                TextSpan(
                  text: "Terms of Use, Privacy Policy, Community Guildelines,",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.primary),
                ),
                TextSpan(
                  text: " and",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: .5),
                      ),
                ),
                TextSpan(
                  text: " Cookie Policy.",
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
