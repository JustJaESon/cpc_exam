import 'package:cpc_exam/features/authentication/presentation/cubit/otp_cubit/otp_cubit.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/register_cubit/register_state.dart';
import 'package:cpc_exam/features/authentication/presentation/pages/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../components/core/service_locator/injection_container.dart';
import '../cubit/register_cubit/register_cubit.dart';
import '../widgets/register_widgets/email_step_widget.dart';
import '../widgets/register_widgets/otp_step_widget.dart';
import '../widgets/register_widgets/password_step_widget.dart';
import '../widgets/sign_in_sign_up_widget.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => RegisterCubit(sl())),
        BlocProvider(create: (context) => OtpCubit()),
      ],
      child: PopScope(
        canPop: false,
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: BlocBuilder<RegisterCubit, RegisterState>(
                        builder: (context, state) {
                          switch (state.step) {
                            case RegisterStep.email:
                              return const EmailStepWidget();
                            case RegisterStep.otp:
                              return const OtpStepWidget();
                            case RegisterStep.password:
                              return const PasswordStepWidget();
                          }
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                    child: SignInSignUpWidget(
                      text: 'Already have an account?',
                      buttonText: 'Sign In',
                      func: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
