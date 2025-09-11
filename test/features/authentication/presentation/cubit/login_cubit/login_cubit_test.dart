import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/login_cubit/login_cubit.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/login_cubit/login_state.dart';
import 'package:cpc_exam/features/authentication/domain/usecases/login_usecase.dart';

class MockLoginUsecase extends Mock implements LoginUsecase {}

void main() {
  late LoginCubit loginCubit;
  late MockLoginUsecase mockLoginUsecase;

  setUp(() {
    mockLoginUsecase = MockLoginUsecase();
    loginCubit = LoginCubit(mockLoginUsecase);
  });

  tearDown(() {
    loginCubit.close();
  });

  group('LoginCubit Form Validations', () {
    test('initial state is correct', () {
      expect(loginCubit.state, const LoginState());
    });

    blocTest<LoginCubit, LoginState>(
      'emits emailError when invalid email is entered',
      build: () => loginCubit,
      act: (cubit) => cubit.emailChanged('invalidemail'),
      expect: () => [
        const LoginState(
          email: 'invalidemail',
          emailError: "Ensure that you're entering the correct email",
        ),
      ],
    );

    blocTest<LoginCubit, LoginState>(
      'emits passwordError when invalid password is entered',
      build: () => loginCubit,
      act: (cubit) => cubit.passwordChanged('123'),
      expect: () => [
        const LoginState(
          password: '123',
          passwordError: "Password must be at least 6 characters",
        ),
      ],
    );
    blocTest<LoginCubit, LoginState>(
      'emits both emailError and passwordError for invalid inputs after validateForm',
      build: () => loginCubit,
      act: (cubit) {
        cubit.emailChanged('invalidemail');
        cubit.passwordChanged('123');
        cubit.validateForm();
      },
      expect: () => [
        const LoginState(
          email: 'invalidemail',
          emailError: "Ensure that you're entering the correct email",
        ),
        const LoginState(
          email: 'invalidemail',
          password: '123',
          emailError: "Ensure that you're entering the correct email",
          passwordError: "Password must be at least 6 characters",
        ),
      ],
    );

    blocTest<LoginCubit, LoginState>(
      'toggles agreement correctly',
      build: () => loginCubit,
      act: (cubit) => cubit.toggleAgreement(true),
      expect: () => [
        const LoginState(hasAgreed: true),
      ],
    );

    blocTest<LoginCubit, LoginState>(
      'canLogin returns true when form is valid and agreed',
      build: () => loginCubit,
      act: (cubit) {
        cubit.emailChanged('test@example.com');
        cubit.passwordChanged('123456');
        cubit.toggleAgreement(true);
      },
      verify: (cubit) {
        expect(cubit.state.canLogin, true);
      },
    );
  });
}
