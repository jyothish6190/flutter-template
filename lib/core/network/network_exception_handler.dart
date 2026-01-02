import 'package:dio/dio.dart';
import '../error/failures.dart';

class NetworkExceptionHandler {
  static Failure handle(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return const NetworkFailure('Connection timed out');
        case DioExceptionType.connectionError:
          return const NetworkFailure('No internet connection');
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode == 401) {
            return const ServerFailure('Unauthorized access');
          } else if (statusCode == 404) {
             return const ServerFailure('Resource not found');
          } else if (statusCode != null && statusCode >= 500) {
            return const ServerFailure('Internal server error');
          }
          return ServerFailure('Server error: $statusCode');
        case DioExceptionType.cancel:
          return const NetworkFailure('Request cancelled');
        case DioExceptionType.unknown:
          if (error.error.toString().contains('SocketException')) {
            return const NetworkFailure('No internet connection');
          }
          return const NetworkFailure('Unexpected error occurred');
        case DioExceptionType.badCertificate:
           return const NetworkFailure('Secure connection failed');
      }
    } else if (error is FormatException) {
      return const ServerFailure('Bad response format');
    } else {
      return const ServerFailure('Unexpected error');
    }
  }
}
