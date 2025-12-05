class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;
  
  AppException({
    required this.message,
    this.code,
    this.details,
  });
  
  @override
  String toString() => message;
}

class NetworkException extends AppException {
  NetworkException({
    super.message = 'Network error occurred',
    super.code,
    super.details,
  });
}

class AuthException extends AppException {
  AuthException({
    super.message = 'Authentication error',
    super.code,
    super.details,
  });
}

class ValidationException extends AppException {
  ValidationException({
    super.message = 'Validation error',
    super.code,
    super.details,
  });
}

class ServerException extends AppException {
  ServerException({
    super.message = 'Server error occurred',
    super.code,
    super.details,
  });
}

class CacheException extends AppException {
  CacheException({
    super.message = 'Cache error occurred',
    super.code,
    super.details,
  });
}

class NotFoundException extends AppException {
  NotFoundException({
    super.message = 'Resource not found',
    super.code,
    super.details,
  });
}

class UnauthorizedException extends AppException {
  UnauthorizedException({
    super.message = 'Unauthorized access',
    super.code,
    super.details,
  });
}