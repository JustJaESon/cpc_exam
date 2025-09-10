import 'package:dartz/dartz.dart';

import '../../../../components/failure.dart';

abstract class AuthenticationRepository {
  Future<Either<String, Failure>> login(
      {required String email, required String password});
  Future<Either<String, Failure>> register(
      {required String email, required String password});
}
