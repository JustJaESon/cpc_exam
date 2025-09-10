import 'package:cpc_exam/features/authentication/presentation/widgets/custom_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/register_cubit/register_cubit.dart';
import '../../cubit/register_cubit/register_state.dart';
import '../login_widgets/login_button_widget.dart';

class EmailStepWidget extends StatelessWidget {
  const EmailStepWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Login",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              CustomTextFieldWidget(
                label: "Mobile number or Email",
                isPassword: false,
                errorText: state.emailError,
                onChanged: (value) =>
                    context.read<RegisterCubit>().emailChanged(value),
              ),
              const SizedBox(height: 30),
              LoginButtonWidget(
                isEnabled: state.canProceed && state.email.isNotEmpty,
                text: "Next",
                onPressed: () {
                  final registerCubit =
                      BlocProvider.of<RegisterCubit>(context, listen: false);
                  registerCubit.nextStep();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
