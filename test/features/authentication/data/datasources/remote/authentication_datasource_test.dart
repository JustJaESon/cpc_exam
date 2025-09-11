import 'package:cpc_exam/features/authentication/data/datasources/remote/authentication_datasource.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late AuthenticationRemoteDataSourceImpl datasource;

  setUp(() {
    mockDio = MockDio();
    datasource = AuthenticationRemoteDataSourceImpl(dio: mockDio);
  });

  final testEmail = 'test@example.com';
  final testPassword = 'Password123!';
  final loginResponseJson = {"token": "token_abc123"};

  test('login returns LoginResponseModel when Dio returns 200', () async {
    when(() => mockDio.post('/login', data: {
          "email": testEmail,
          "password": testPassword,
        })).thenAnswer((_) async => Response(
          requestOptions: RequestOptions(path: '/login'),
          statusCode: 200,
          data: loginResponseJson,
        ));

    final result = await datasource.login(testEmail, testPassword);

    expect(result.token, 'token_abc123');
    verify(() => mockDio.post('/login', data: {
          "email": testEmail,
          "password": testPassword,
        })).called(1);
  });

  test('register returns LoginResponseModel when Dio returns 200', () async {
    when(() => mockDio.post('/register', data: {
          "email": testEmail,
          "password": testPassword,
        })).thenAnswer((_) async => Response(
          requestOptions: RequestOptions(path: '/register'),
          statusCode: 200,
          data: loginResponseJson,
        ));

    final result = await datasource.register(testEmail, testPassword);

    expect(result.token, 'token_abc123');
    verify(() => mockDio.post('/register', data: {
          "email": testEmail,
          "password": testPassword,
        })).called(1);
  });
}
