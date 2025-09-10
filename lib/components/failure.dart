class Failure {
  final FailureType type;
  final String message;

  const Failure(this.type, this.message);
}

class ConnectionFailure extends Failure {
  const ConnectionFailure(String message)
      : super(FailureType.connectionTimeout, message);
}

class ServerFailure extends Failure {
  const ServerFailure(String message) : super(FailureType.serverError, message);
}

enum FailureType {
  connectionTimeout,
  serverError,
  unauthorized,
  notFound,
  unknown,
}
