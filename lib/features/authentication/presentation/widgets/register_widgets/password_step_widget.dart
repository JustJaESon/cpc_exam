import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/register_cubit/register_cubit.dart';
import '../../cubit/register_cubit/register_state.dart';
import '../../pages/login_screen.dart';
import '../custom_text_field_widget.dart';
import '../login_widgets/login_button_widget.dart';

class PasswordStepWidget extends StatelessWidget {
  const PasswordStepWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) async {
        if (state.status == RegisterStatus.success) {
          await showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              title: Text(
                "Registration Successful",
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              content: Text("Your account has been created successfully.",
                  style: Theme.of(context).textTheme.titleLarge!),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text("OK"),
                ),
              ],
            ),
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
          );
        }

        if (state.status == RegisterStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.registerError ?? "Registration failed"),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: BlocBuilder<RegisterCubit, RegisterState>(
        builder: (context, state) {
          final cubit = context.read<RegisterCubit>();

          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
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
                        context: context,
                        text: "Minimum 8 characters",
                        isValid: state.isMinLengthValid),
                    _buildValidationItem(
                        context: context,
                        text: "At least 1 capital letter",
                        isValid: state.hasCapitalLetter),
                    _buildValidationItem(
                        context: context,
                        text: "At least 1 number",
                        isValid: state.hasNumber),
                    _buildValidationItem(
                        context: context,
                        text: "Valid characters only (!@#\$&*~)",
                        isValid: state.hasValidCharacters),
                  ],
                ),
                const SizedBox(height: 30),
                LoginButtonWidget(
                  isEnabled: state.canProceed &&
                      state.status != RegisterStatus.loading,
                  text: state.status == RegisterStatus.loading
                      ? "Registering..."
                      : "Next",
                  onPressed: () {
                    cubit.registerUser();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildValidationItem(
      {required String text,
      required bool isValid,
      required BuildContext context}) {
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
          Text(text,
              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: isValid ? Colors.green : Colors.red,
                  )),
        ],
      ),
    );
  }
}
