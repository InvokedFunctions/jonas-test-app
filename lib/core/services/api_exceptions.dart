class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class BadRequestException extends ApiException {
  BadRequestException() : super('Bad request');
}

class UnauthorizedException extends ApiException {
  UnauthorizedException() : super('Unauthorized access');
}

class ForbiddenException extends ApiException {
  ForbiddenException() : super('Access forbidden');
}

class NotFoundException extends ApiException {
  NotFoundException() : super('Resource not found');
}

class ServerException extends ApiException {
  ServerException() : super('Server error. Please try again later');
}

class NoInternetException extends ApiException {
  NoInternetException() : super('No internet connection');
}
