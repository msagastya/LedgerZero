class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException(this.message, [this.prefix]);

  @override
  String toString() {
    return '$prefix$message';
  }
}

class FetchDataException extends AppException {
  FetchDataException([String? message])
      : super(message ?? 'Error During Communication: ', 'Network Error');
}

class BadRequestException extends AppException {
  BadRequestException([String? message])
      : super(message ?? 'Invalid Request: ', 'Bad Request');
}

class UnauthorizedException extends AppException {
  UnauthorizedException([String? message])
      : super(message ?? 'Unauthorized: ', 'Authentication Error');
}

class InvalidInputException extends AppException {
  InvalidInputException([String? message])
      : super(message ?? 'Invalid Input: ', 'Input Error');
}

class BiometricException extends AppException {
  BiometricException([String? message])
      : super(message ?? 'Biometric Authentication Failed: ', 'Security Error');
}

class PermissionDeniedException extends AppException {
  PermissionDeniedException([String? message])
      : super(message ?? 'Permission Denied: ', 'Permission Error');
}
