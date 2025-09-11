import 'package:dio/dio.dart';
import 'failure.dart';

class DioFailureMapper {
  static Failure map(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return ConnectionFailure("Connection timeout");
    }

    final statusCode = e.response?.statusCode;

    switch (statusCode) {
      case 400:
        return Failure(FailureType.unauthorized, "Invalid request");
      case 401:
        return Failure(FailureType.unauthorized, "Unauthorized");
      case 404:
        return Failure(FailureType.notFound, "Not found");
      case 500:
        return ServerFailure("Internal server error");
      default:
        return Failure(FailureType.unknown, e.message ?? "Unknown error");
    }
  }
}
