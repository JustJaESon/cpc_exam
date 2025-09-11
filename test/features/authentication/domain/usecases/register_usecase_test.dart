import 'package:cpc_exam/components/core/error/failure.dart';
import 'package:cpc_exam/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:cpc_exam/features/authentication/domain/usecases/register_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRepository extends Mock implements AuthenticationRepository {}

void main() {
  late RegisterUsecase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = RegisterUsecase(mockRepository);
  });

  test('execute returns token when repository succeeds', () async {
    when(() => mockRepository.register(
        email: "test@test.com",
        password: "12345678")).thenAnswer((_) async => Right("abc123"));

    final result =
        await usecase.execute(email: "test@test.com", password: "12345678");

    expect(result.isRight(), true);
    result.fold((l) => null, (r) => expect(r, "abc123"));
  });

  test('execute returns Failure when repository fails', () async {
    when(() => mockRepository.register(
            email: "test@test.com", password: "12345678"))
        .thenAnswer((_) async => Left(ServerFailure("Error")));

    final result =
        await usecase.execute(email: "test@test.com", password: "12345678");

    expect(result.isLeft(), true);
    result.fold((l) => expect(l, isA<Failure>()), (r) => null);
  });
}
