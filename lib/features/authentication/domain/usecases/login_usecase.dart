import 'package:cpc_exam/components/core/error/failure.dart';
import 'package:cpc_exam/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class LoginUsecase {
  final AuthenticationRepository _authenticationRepository;

  LoginUsecase(this._authenticationRepository);

  Future<Either<Failure, String>> execute(
      {required String email, required String password}) async {
    return await _authenticationRepository.login(
        email: email, password: password);
  }
}
