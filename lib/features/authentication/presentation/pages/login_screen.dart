import 'package:cpc_exam/features/authentication/presentation/cubit/login_cubit/login_state.dart';
import 'package:cpc_exam/features/authentication/presentation/widgets/custom_text_field_widget.dart';
import 'package:cpc_exam/features/authentication/presentation/widgets/sign_in_sign_up_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../components/core/service_locator/injection_container.dart';
import '../cubit/login_cubit/login_cubit.dart';
import '../widgets/login_widgets/forgot_password_widget.dart';
import '../widgets/login_widgets/login_button_widget.dart';
import '../widgets/login_widgets/privacy_policy_checkbox_widget.dart';
import '../widgets/login_widgets/social_login_widget.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: BlocProvider(
              create: (context) => LoginCubit(sl()),
              child: BlocBuilder<LoginCubit, LoginState>(
                builder: (context, state) {
                  final cubit = context.read<LoginCubit>();
                  return SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Column(
                        spacing: 20,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Login",
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall!
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                          Column(
                            spacing: 12,
                            children: [
                              CustomTextFieldWidget(
                                label: "Mobile number or Email",
                                isPassword: false,
                                errorText: state.emailError,
                                onChanged: cubit.emailChanged,
                              ),
                              CustomTextFieldWidget(
                                label: "Password",
                                isPassword: true,
                                isPasswordVisible: state.isPasswordVisible,
                                errorText: state.passwordError,
                                onChanged: cubit.passwordChanged,
                                onTogglePassword:
                                    cubit.togglePasswordVisibility,
                              ),
                              ForgotPasswordWidget(),
                            ],
                          ),
                          LoginButtonWidget(
                            onPressed: () {
                              context.read<LoginCubit>().login(context);
                            },
                            isEnabled: state.canLogin,
                          ),
                          PrivacyPolicyCheckboxWidget(
                            hasAgreed: state.hasAgreed,
                          ),
                          SignInSignUpWidget(
                            text: "Don't have an account yet?",
                            buttonText: "Sign up",
                            func: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const RegisterScreen()),
                              );
                            },
                          ),
                          Column(
                            spacing: 16,
                            children: [
                              SocialLoginWidget(
                                logo: "assets/images/google_logo.png",
                                label: "Continue with Google",
                              ),
                              SocialLoginWidget(
                                logo: "assets/images/facebook_logo.png",
                                label: "Continue with Facebook",
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
