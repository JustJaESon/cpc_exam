import 'package:dartz/dartz.dart';
import '../../../../components/core/error/dio_failure_mapper.dart';
import '../../../../components/core/error/failure.dart';
import '../../domain/repositories/authentication_repository.dart';
import 'package:dio/dio.dart';
import '../datasources/remote/authentication_datasource.dart';

class AuthenticationRepositoryImpl implements AuthenticationRepository {
  final AuthenticationRemoteDataSource _remoteDataSource;

  AuthenticationRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<Failure, String>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.login(email, password);
      return Right(result.token);
    } on DioException catch (e) {
      return Left(DioFailureMapper.map(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> register({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remoteDataSource.register(email, password);
      return Right(result.token);
    } on DioException catch (e) {
      return Left(DioFailureMapper.map(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
