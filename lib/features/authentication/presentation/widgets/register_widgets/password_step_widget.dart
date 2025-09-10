import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/register_cubit/register_cubit.dart';
import '../../cubit/register_cubit/register_state.dart';
import '../custom_text_field_widget.dart';
import '../login_widgets/login_button_widget.dart';

class PasswordStepWidget extends StatelessWidget {
  const PasswordStepWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final cubit = context.read<RegisterCubit>();

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Password",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 20),
              CustomTextFieldWidget(
                label: "Password",
                isPassword: true,
                isPasswordVisible: state.isPasswordVisible,
                errorText: state.passwordError,
                onChanged: cubit.passwordChanged,
                onTogglePassword: cubit.togglePasswordVisibility,
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildValidationItem(
                      text: "Minimum 8 characters",
                      isValid: state.isMinLengthValid),
                  _buildValidationItem(
                      text: "At least 1 capital letter",
                      isValid: state.hasCapitalLetter),
                  _buildValidationItem(
                      text: "At least 1 number", isValid: state.hasNumber),
                  _buildValidationItem(
                      text: "Valid characters only (!@#\$&*~)",
                      isValid: state.hasValidCharacters),
                ],
              ),
              const SizedBox(height: 30),
              LoginButtonWidget(
                isEnabled: state.canProceed,
                text: "Next",
                onPressed: cubit.nextStep,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildValidationItem({required String text, required bool isValid}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: isValid ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: isValid ? Colors.green : Colors.red,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
