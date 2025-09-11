import 'package:dartz/dartz.dart';

import '../../../../components/core/error/failure.dart';
import '../repositories/authentication_repository.dart';

class RegisterUsecase {
  final AuthenticationRepository _authenticationRepository;

  RegisterUsecase(this._authenticationRepository);

  Future<Either<Failure, String>> execute(
      {required String email, required String password}) async {
    return await _authenticationRepository.register(
        email: email, password: password);
  }
}
