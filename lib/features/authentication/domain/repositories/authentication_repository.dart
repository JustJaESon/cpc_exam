import 'package:dartz/dartz.dart';

import '../../../../components/core/error/failure.dart';

abstract class AuthenticationRepository {
  Future<Either<Failure, String>> login(
      {required String email, required String password});
  Future<Either<Failure, String>> register(
      {required String email, required String password});
}
