import 'package:cpc_exam/features/authentication/domain/usecases/register_usecase.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/register_cubit/register_cubit.dart';
import 'package:cpc_exam/features/authentication/presentation/cubit/register_cubit/register_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRegisterUsecase extends Mock implements RegisterUsecase {}

void main() {
  late RegisterCubit registerCubit;
  late MockRegisterUsecase mockRegisterUsecase;

  setUp(() {
    mockRegisterUsecase = MockRegisterUsecase();
    registerCubit = RegisterCubit(mockRegisterUsecase);
  });

  tearDown(() {
    registerCubit.close();
  });

  group('RegisterCubit', () {
    blocTest<RegisterCubit, RegisterState>(
      'emits emailError when an invalid email is entered',
      build: () => registerCubit,
      act: (cubit) => cubit.emailChanged('invalidemail'),
      expect: () => [
        const RegisterState(
          email: 'invalidemail',
          emailError: 'Enter a valid email',
          canProceed: false,
        ),
      ],
    );

    blocTest<RegisterCubit, RegisterState>(
      'emits correct password validation states for invalid password',
      build: () => registerCubit,
      act: (cubit) => cubit.passwordChanged('123'),
      expect: () => [
        const RegisterState(
          password: '123',
          passwordError: 'Minimum 8 characters',
          isMinLengthValid: false,
          hasCapitalLetter: false,
          hasNumber: true,
          hasValidCharacters: true,
          canProceed: false,
        ),
      ],
    );
    blocTest<RegisterCubit, RegisterState>(
      'emits correct state after entering invalid email and then password without advancing step',
      build: () => registerCubit,
      act: (cubit) {
        cubit.emailChanged('invalidemail');
        cubit.passwordChanged('123');
      },
      expect: () => [
        const RegisterState(
          step: RegisterStep.email,
          email: 'invalidemail',
          emailError: 'Enter a valid email',
          otp: '',
          password: '',
          passwordError: null,
          isPasswordVisible: false,
          isMinLengthValid: false,
          hasCapitalLetter: false,
          hasNumber: false,
          hasValidCharacters: false,
          canProceed: false,
          status: RegisterStatus.initial,
          registerError: null,
        ),
        const RegisterState(
          step: RegisterStep.email,
          email: 'invalidemail',
          emailError: null,
          otp: '',
          password: '123',
          passwordError: 'Minimum 8 characters',
          isPasswordVisible: false,
          isMinLengthValid: false,
          hasCapitalLetter: false,
          hasNumber: true,
          hasValidCharacters: true,
          canProceed: false,
          status: RegisterStatus.initial,
          registerError: null,
        ),
      ],
    );

    blocTest<RegisterCubit, RegisterState>(
      'can proceed when all password rules are valid',
      build: () => registerCubit,
      act: (cubit) => cubit.passwordChanged('Valid123!'),
      expect: () => [
        const RegisterState(
          password: 'Valid123!',
          passwordError: null,
          isMinLengthValid: true,
          hasCapitalLetter: true,
          hasNumber: true,
          hasValidCharacters: true,
          canProceed: true,
        ),
      ],
    );
  });
}
