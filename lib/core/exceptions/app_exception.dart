import 'package:dio/dio.dart';
import 'package:floward_task/core/extensions/response.dart';

enum AppExceptionType {
  badRequest,
  notFound,
  serverError,
  timeout,
  network,
  unknown,
  unauthenticated,
}

abstract class AppException implements Exception {
  final String message;
  final AppExceptionType type;

  AppException({
    required this.message,
    required this.type,
  });
}

class BadRequestException extends AppException {
  BadRequestException({
    required super.message,
  }) : super(type: AppExceptionType.badRequest);
}

class NotFoundException extends AppException {
  NotFoundException({required super.message})
      : super(type: AppExceptionType.notFound);
}

class ServerErrorException extends AppException {
  ServerErrorException({required super.message})
      : super(type: AppExceptionType.serverError);
}

class TimeoutException extends AppException {
  TimeoutException({required super.message})
      : super(type: AppExceptionType.timeout);
}

class NetworkException extends AppException {
  NetworkException({required super.message})
      : super(type: AppExceptionType.network);
}

class UnknownException extends AppException {
  UnknownException({required super.message})
      : super(type: AppExceptionType.unknown);
}

class UnauthenticatedException extends AppException {
  UnauthenticatedException({required super.message})
      : super(type: AppExceptionType.unauthenticated);
}

AppException mapDioException(DioException error) {
  final messageFromApi = error.response?.getMessage;
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return TimeoutException(
          message: messageFromApi ?? 'Connection timed out. Please try again.');

    case DioExceptionType.badCertificate:
    case DioExceptionType.cancel:
    case DioExceptionType.connectionError:
      return NetworkException(
        message: messageFromApi ??
            'Connection error. Please check your internet connection.',
      );

    case DioExceptionType.badResponse:
      final statusCode = error.response?.statusCode ?? 0;
      final errorMessage = messageFromApi ?? 'Unknown error';

      if (statusCode == 400) {
        return BadRequestException(
          message: messageFromApi ?? 'Bad Request: $errorMessage',
        );
      } else if (statusCode == 401 || statusCode == 403) {
        return UnauthenticatedException(
          message: messageFromApi ?? 'Unauthorized: $errorMessage',
        );
      } else if (statusCode == 404) {
        return NotFoundException(
          message: messageFromApi ?? 'Not Found: $errorMessage',
        );
      } else if (statusCode >= 500) {
        return ServerErrorException(
          message: messageFromApi ?? 'Server error: $errorMessage',
        );
      } else {
        return UnknownException(
          message:
              messageFromApi ?? 'Received invalid status code: $statusCode',
        );
      }

    case DioExceptionType.unknown:
      return UnknownException(
        message: messageFromApi ?? 'Something went wrong: ${error.message}',
      );
  }
}
