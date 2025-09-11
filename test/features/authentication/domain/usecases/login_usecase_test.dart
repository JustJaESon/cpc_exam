import 'package:cpc_exam/components/core/error/failure.dart';
import 'package:cpc_exam/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:cpc_exam/features/authentication/domain/usecases/login_usecase.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

class MockAuthenticationRepository extends Mock
    implements AuthenticationRepository {}

void main() {
  late MockAuthenticationRepository mockRepository;
  late LoginUsecase loginUsecase;

  setUp(() {
    mockRepository = MockAuthenticationRepository();
    loginUsecase = LoginUsecase(mockRepository);
  });

  const testEmail = "test@example.com";
  const testPassword = "Password123!";
  const testToken = "token_abc123";

  test('should return token when login is successful', () async {
    when(() => mockRepository.login(email: testEmail, password: testPassword))
        .thenAnswer((_) async => const Right(testToken));

    final result =
        await loginUsecase.execute(email: testEmail, password: testPassword);

    expect(result.isRight(), true);
    result.fold(
      (_) => fail('Expected Right with token, got Left'),
      (token) => expect(token, testToken),
    );

    verify(() => mockRepository.login(email: testEmail, password: testPassword))
        .called(1);
  });

  test('should return failure when login fails', () async {
    final failure = Failure(FailureType.unauthorized, "Unauthorized");
    when(() => mockRepository.login(email: testEmail, password: testPassword))
        .thenAnswer((_) async => Left(failure));

    final result =
        await loginUsecase.execute(email: testEmail, password: testPassword);

    expect(result.isLeft(), true);
    result.fold(
      (f) => expect(f, failure),
      (_) => fail('Expected Left with failure, got Right'),
    );

    verify(() => mockRepository.login(email: testEmail, password: testPassword))
        .called(1);
  });
}
