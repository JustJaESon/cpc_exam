import "package:cpc_exam/features/authentication/domain/usecases/login_usecase.dart";
import "package:cpc_exam/features/authentication/domain/usecases/register_usecase.dart";
import "package:cpc_exam/features/authentication/presentation/cubit/register_cubit/register_cubit.dart";
import "package:dio/dio.dart";
import "package:get_it/get_it.dart";

import "../../../features/authentication/data/datasources/remote/authentication_datasource.dart";
import "../../../features/authentication/data/repositories/authentication_repository_impl.dart";
import "../../../features/authentication/domain/repositories/authentication_repository.dart";
import "../network/dio_client.dart";

final sl = GetIt.I;

Future<void> init() async {
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton<DioClient>(() => DioClient());

  sl.registerLazySingleton<AuthenticationRemoteDataSource>(
    () => AuthenticationRemoteDataSourceImpl(dio: sl<DioClient>().dio),
  );

  sl.registerSingleton<AuthenticationRepository>(
      AuthenticationRepositoryImpl(sl()));

  sl.registerLazySingleton(() => LoginUsecase(sl()));
  sl.registerLazySingleton(() => RegisterUsecase(sl()));

  sl.registerFactory<RegisterCubit>(() => RegisterCubit(sl()));
}
