import 'package:dio/dio.dart';
import '../../models/login_response_model.dart';

abstract class AuthenticationRemoteDataSource {
  Future<LoginResponseModel> login(String email, String password);
  Future<LoginResponseModel> register(String email, String password);
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  final Dio dio;

  AuthenticationRemoteDataSourceImpl({required this.dio});

  @override
  Future<LoginResponseModel> login(String email, String password) async {
    final response = await dio.post("/login", data: {
      "email": email,
      "password": password,
    });
    return LoginResponseModel.fromJson(response.data);
  }

  @override
  Future<LoginResponseModel> register(String email, String password) async {
    final response = await dio.post("/register", data: {
      "email": email,
      "password": password,
    });
    return LoginResponseModel.fromJson(response.data);
  }
}
